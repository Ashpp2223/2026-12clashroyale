"""Experimental patch: run the original Virbox initializer, then alter one gate."""

import argparse
import struct
from pathlib import Path

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from keystone import Ks, KS_ARCH_ARM64, KS_MODE_LITTLE_ENDIAN


ROOT = Path(__file__).resolve().parent
SOURCE = ROOT / "libcrtracker.so"
OUTPUT = ROOT / "original-init-gate-probe.so"
WRAPPER_VA = 0x1000
TARGET_VA = 0x362D34


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--trace-slots", action="store_true")
    parser.add_argument("--trace-chain", action="store_true")
    parser.add_argument("--fix-tagged-self", action="store_true")
    args = parser.parse_args()
    data = bytearray(SOURCE.read_bytes())
    targets = ([0x35B520, 0x35B574, 0x35B5AC, 0x356DE4,
                0x356AB0, 0x356C3C] if args.trace_chain else
               [0x35B520] if args.trace_slots else [])
    probe_va = 0x1400 if args.trace_chain else 0x1100
    page_va = 0x356000 if args.trace_chain or args.fix_tagged_self else 0x35B000
    page_size = 0x60000 if args.trace_chain else 0x1000
    trace_patch = ""
    if args.trace_slots or args.trace_chain or args.fix_tagged_self:
        trace_patch = f"""
        movz x10, #{page_va & 0xffff}
        movk x10, #{page_va >> 16}, lsl #16
        add x10, x9, x10
        mov x0, x10
        mov x1, #{page_size}
        mov x2, #7
        mov x8, #226
        svc #0
        """
        branches = [(target, probe_va) for target in targets]
        if args.trace_chain:
            branches.extend([(0x356EC4, 0x1600), (0x356B60, 0x1800)])
        for target, destination in branches:
            branch = 0x94000000 | (((destination - target) // 4) & 0x03FFFFFF)
            trace_patch += f"""
            movz x10, #{target & 0xffff}
            movk x10, #{target >> 16}, lsl #16
            add x10, x9, x10
            movz w11, #{branch & 0xffff}
            movk w11, #{branch >> 16}, lsl #16
            str w11, [x10]
            dc cvau, x10
            ic ivau, x10
            """
        if args.trace_chain or args.fix_tagged_self:
            # The candidate is tagged (0xb4...), while its in-object self pointer
            # is masked before comparison at 0x356b74. Normalize both sides.
            mask_bytes, _ = Ks(KS_ARCH_ARM64, KS_MODE_LITTLE_ENDIAN).asm(
                "and x22, x1, #0xffffffffffffff", addr=0x356AAC)
            mask_insn = int.from_bytes(bytes(mask_bytes), "little")
            trace_patch += f"""
            movz x10, #0x6aac
            movk x10, #0x35, lsl #16
            add x10, x9, x10
            movz w11, #{mask_insn & 0xffff}
            movk w11, #{mask_insn >> 16}, lsl #16
            str w11, [x10]
            dc cvau, x10
            ic ivau, x10
            """
        trace_patch += f"""
        dsb ish
        isb
        movz x0, #{page_va & 0xffff}
        movk x0, #{page_va >> 16}, lsl #16
        add x0, x9, x0
        mov x1, #{page_size}
        mov x2, #5
        mov x8, #226
        svc #0
        """
    asm = f"""
        stp x29, x30, [sp, #-0x30]!
        mov x29, sp
        stp x0, x1, [sp, #0x10]
        str x2, [sp, #0x20]
        bl #0x23330
        adrp x9, #0x1000
        sub x9, x9, #0x1000
        movz x10, #0x2d34
        movk x10, #0x36, lsl #16
        add x10, x9, x10
        and x0, x10, #0xfffffffffffff000
        mov x1, #0x1000
        mov x2, #7
        mov x8, #226
        svc #0
        movz w11, #0x20
        movk w11, #0x5280, lsl #16
        str w11, [x10]
        movz w11, #0x03c0
        movk w11, #0xd65f, lsl #16
        str w11, [x10, #4]
        dc cvau, x10
        ic ivau, x10
        dsb ish
        isb
        and x0, x10, #0xfffffffffffff000
        mov x1, #0x1000
        mov x2, #5
        mov x8, #226
        svc #0
        {trace_patch}
        ldp x29, x30, [sp], #0x30
        ret
    """
    encoded, count = Ks(KS_ARCH_ARM64, KS_MODE_LITTLE_ENDIAN).asm(asm, addr=WRAPPER_VA)
    code = bytes(encoded)
    assert len(code) < (0x400 if args.trace_chain else 0x200) and count > 0
    assert not any(data[WRAPPER_VA:WRAPPER_VA + len(code)])
    data[WRAPPER_VA:WRAPPER_VA + len(code)] = code
    if args.trace_slots or args.trace_chain:
        probe_asm = """
            stp x29, x30, [sp, #-0x40]!
            mov x29, sp
            stp x1, x2, [sp, #0x10]
            bl #0x3558e0
            str w0, [sp, #0x20]
            ldr x9, [sp, #0x18]
            ldr x4, [x9]
            ldr x3, [sp, #0x10]
            ldr w5, [sp, #0x20]
            ldr x6, [sp, #8]
            mov w0, #4
            adrp x1, #0x1000
            add x1, x1, #0x500
            adrp x2, #0x1000
            add x2, x2, #0x520
            bl #0x3d6bd0
            ldr w0, [sp, #0x20]
            ldp x29, x30, [sp], #0x40
            ret
        """
        probe_code, _ = Ks(KS_ARCH_ARM64, KS_MODE_LITTLE_ENDIAN).asm(probe_asm, addr=probe_va)
        assert len(probe_code) < 0x100
        assert not any(data[probe_va:probe_va + len(probe_code)])
        data[probe_va:probe_va + len(probe_code)] = bytes(probe_code)
        tag = b"TrackerSlot\0"
        fmt = b"addr=%llx value=%llx ok=%d pc=%llx\0"
        data[0x1500:0x1500 + len(tag)] = tag
        data[0x1520:0x1520 + len(fmt)] = fmt
        if args.trace_chain:
            validator_asm = """
                stp x29, x30, [sp, #-0x30]!
                mov x29, sp
                stp x1, x2, [sp, #0x10]
                bl #0x356a54
                str w0, [sp, #0x20]
                ldr x3, [sp, #0x10]
                mov w4, w0
                mov w0, #4
                adrp x1, #0x1000
                add x1, x1, #0x700
                adrp x2, #0x1000
                add x2, x2, #0x720
                bl #0x3d6bd0
                ldr w0, [sp, #0x20]
                ldp x29, x30, [sp], #0x30
                ret
            """
            validator_code, _ = Ks(KS_ARCH_ARM64, KS_MODE_LITTLE_ENDIAN).asm(validator_asm, addr=0x1600)
            assert len(validator_code) < 0x100
            assert not any(data[0x1600:0x1600 + len(validator_code)])
            data[0x1600:0x1600 + len(validator_code)] = bytes(validator_code)
            data[0x1700:0x1700 + len(b"TrackerCheck\0")] = b"TrackerCheck\0"
            data[0x1720:0x1720 + len(b"cand=%llx result=%d\0")] = b"cand=%llx result=%d\0"
            fields_asm = """
                stp x29, x30, [sp, #-0x30]!
                mov x29, sp
                stp x1, x2, [sp, #0x10]
                bl #0x3558e0
                str w0, [sp, #0x20]
                cbz w0, done
                ldr x10, [sp, #0x18]
                ldr x3, [x10, #0x38]
                ldr x4, [x10, #0x210]
                ldr x5, [x10, #0x218]
                ldr w6, [x10, #0x60]
                ldr w7, [x10, #0x20]
                mov w0, #4
                adrp x1, #0x1000
                add x1, x1, #0x900
                adrp x2, #0x1000
                add x2, x2, #0x920
                bl #0x3d6bd0
                ldr x10, [sp, #0x18]
                ldr x3, [x10, #0xa8]
                mov w0, #4
                adrp x1, #0x1000
                add x1, x1, #0x900
                adrp x2, #0x1000
                add x2, x2, #0x980
                bl #0x3d6bd0
            done:
                ldr w0, [sp, #0x20]
                ldp x29, x30, [sp], #0x30
                ret
            """
            fields_code, _ = Ks(KS_ARCH_ARM64, KS_MODE_LITTLE_ENDIAN).asm(fields_asm, addr=0x1800)
            assert len(fields_code) < 0x100
            assert not any(data[0x1800:0x1800 + len(fields_code)])
            data[0x1800:0x1800 + len(fields_code)] = bytes(fields_code)
            data[0x1900:0x1900 + len(b"TrackerFields\0")] = b"TrackerFields\0"
            fields_fmt = b"self=%llx tail0=%llx tail1=%llx id=%u type=%u\0"
            data[0x1920:0x1920 + len(fields_fmt)] = fields_fmt
            data[0x1980:0x1980 + len(b"next=%llx\0")] = b"next=%llx\0"
    for at in range(0x161848, 0x161a28, 16):
        tag, value = struct.unpack_from("<QQ", data, at)
        if tag == 12:  # DT_INIT
            assert value == 0x23330
            struct.pack_into("<Q", data, at + 8, WRAPPER_VA)
            break
    else:
        raise ValueError("DT_INIT not found")
    output = ROOT / ("original-init-chain-probe.so" if args.trace_chain else
                     "original-init-slot-probe.so" if args.trace_slots else
                     "original-init-tagfix.so" if args.fix_tagged_self else OUTPUT.name)
    output.write_bytes(data)
    print(output, len(code), len(data))
    for item in Cs(CS_ARCH_ARM64, CS_MODE_ARM).disasm(code, WRAPPER_VA):
        print(f"{item.address:#x} {item.mnemonic} {item.op_str}")


if __name__ == "__main__":
    main()
