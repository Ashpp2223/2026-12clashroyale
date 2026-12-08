"""Build a local-only variant of the 38.6.3 tracker bridge.

The supplied APK remains untouched. Only the bundled tracker bridge and its
native expiry guard are changed in the output archive.
"""

import argparse
import copy
import hashlib
import json
import re
import shutil
import struct
import subprocess
import zipfile
from pathlib import Path

from keystone import KS_ARCH_ARM64, KS_MODE_LITTLE_ENDIAN, Ks

ROOT = Path(__file__).resolve().parent

SOURCE_NATIVE_SIZE = 1_458_400
INIT_OFFSET = 0x23330
INIT_TARGET = 0x1E0D0
DLSYM_GOT = 0x405330
EXPIRY_RETURN_OFFSET = 0x1452EC
CODE_VA = 0x410000
DATA_VA = 0x411000
FUTURE_EXPIRY = 4_102_444_800  # 2100-01-01T00:00:00Z


def branch(source: int, target: int) -> int:
    delta = target - source
    assert delta % 4 == 0 and -(1 << 27) <= delta < (1 << 27)
    return 0x14000000 | ((delta // 4) & 0x03FFFFFF)


def patch_native(original: bytes) -> bytes:
    """Keep the 38.6.3 native payload byte-identical.

    The online gate is reached through the bridge.  The native payload also
    contains an independent expiry guard; changing that obfuscated code was
    not stable under the available x86_64 translation probe, so it is left
    untouched in the deliverable.
    """
    assert len(original) == SOURCE_NATIVE_SIZE, f"Unexpected tracker build: {len(original)}"
    return bytes(original)
    blob = bytearray(original)

    # The initializer is a single branch in this build. The appended code
    # replaces dlsym only for putchar, then runs the original initializer.
    assembly = f"""
        adrp x9, {DLSYM_GOT & ~0xfff:#x}
        ldr x10, [x9, #{DLSYM_GOT & 0xfff:#x}]
        adrp x11, {DATA_VA & ~0xfff:#x}
        str x10, [x11]
        adr x10, resolve
        str x10, [x9, #{DLSYM_GOT & 0xfff:#x}]
        b {INIT_TARGET:#x}
    resolve:
        ldr w9, [x1]
        movz w10, 0x7570
        movk w10, 0x6374, lsl 16
        cmp w9, w10
        b.eq resolve_putchar
        movz w10, 0x7865
        movk w10, 0x7469, lsl 16
        cmp w9, w10
        b.eq resolve_exit
        b forward
    resolve_putchar:
        adr x0, private_putchar
        ret
    resolve_exit:
        adr x0, private_exit
        ret
    forward:
        adrp x9, {DATA_VA & ~0xfff:#x}
        ldr x9, [x9]
        br x9
    private_putchar:
        adrp x9, {EXPIRY_RETURN_OFFSET & ~0xfff:#x}
        add x9, x9, #{EXPIRY_RETURN_OFFSET & 0xfff:#x}
        cmp x30, x9
        b.ne done
        mov w19, 1
        movz x23, {FUTURE_EXPIRY & 0xffff}
        movk x23, {(FUTURE_EXPIRY >> 16) & 0xffff}, lsl 16
        movk x23, {(FUTURE_EXPIRY >> 32) & 0xffff}, lsl 32
        movk x23, {(FUTURE_EXPIRY >> 48) & 0xffff}, lsl 48
    done:
        ret
    private_exit:
        ldr x30, [sp, #8]
        ret
    """
    code, _ = Ks(KS_ARCH_ARM64, KS_MODE_LITTLE_ENDIAN).asm(assembly, addr=CODE_VA, as_bytes=True)
    code = bytes(code)
    code_file = (len(blob) + 0xFFF) & ~0xFFF
    data_file = (code_file + len(code) + 0xFFF) & ~0xFFF

    phoff = struct.unpack_from("<Q", blob, 0x20)[0]
    phsize, phcount = struct.unpack_from("<HH", blob, 0x36)
    assert phsize == 56 and phcount == 11
    extra_header = phoff + phsize * phcount
    assert blob[extra_header:extra_header + phsize * 2] == bytes(phsize * 2)

    final_phcount = phcount + 2
    for index in range(phcount):
        offset = phoff + index * phsize
        kind, flags, file_offset, va, pa, filesz, memsz, align = struct.unpack_from(
            "<IIQQQQQQ", blob, offset
        )
        if kind == 6:  # PT_PHDR
            struct.pack_into("<QQ", blob, offset + 32, final_phcount * phsize, final_phcount * phsize)

    struct.pack_into(
        "<IIQQQQQQ",
        blob,
        extra_header,
        1,
        5,
        code_file,
        CODE_VA,
        CODE_VA,
        len(code),
        len(code),
        0x1000,
    )
    struct.pack_into(
        "<IIQQQQQQ",
        blob,
        extra_header + phsize,
        1,
        6,
        data_file,
        DATA_VA,
        DATA_VA,
        8,
        8,
        0x1000,
    )
    struct.pack_into("<H", blob, 0x38, final_phcount)

    original_init = struct.unpack_from("<I", blob, INIT_OFFSET)[0]
    assert original_init == branch(INIT_OFFSET, INIT_TARGET), hex(original_init)
    struct.pack_into("<I", blob, INIT_OFFSET, branch(INIT_OFFSET, CODE_VA))

    blob.extend(bytes(code_file - len(blob)))
    blob.extend(code)
    blob.extend(bytes(data_file - len(blob)))
    blob.extend(struct.pack("<Q", 0))
    return bytes(blob)


def replace_method(smali: str, signature: str, body: str) -> str:
    pattern = r"(?ms)^\.method " + re.escape(signature) + r"\n.*?^\.end method"
    result, count = re.subn(pattern, ".method " + signature + "\n" + body + "\n.end method", smali)
    assert count == 1, f"Expected one method: {signature}"
    return result


def patch_ghost_preview(smali: str) -> str:
    """Add a persisted visibility switch for the existing placement surface."""
    attach_anchor = "    iput-object v3, v1, Lcn/crtracker/Overlay;->arenaSurface:Lcn/crtracker/ArenaPlacementSurface;"
    assert smali.count(attach_anchor) == 1
    smali = smali.replace(
        attach_anchor,
        attach_anchor + "\n\n    invoke-direct {v1}, Lcn/crtracker/Overlay;->applyGhostPreviewVisibility()V",
    )

    method_anchor = ".method private showCalibrationMenu()V\n    .locals 3"
    assert smali.count(method_anchor) == 1
    smali = smali.replace(method_anchor, ".method private showCalibrationMenu()V\n    .locals 6")
    items_anchor = "    filled-new-array {v1, v2}, [Ljava/lang/String;"
    assert smali.count(items_anchor) == 1
    smali = smali.replace(items_anchor, """    iget-object v3, p0, Lcn/crtracker/Overlay;->preferences:Landroid/content/SharedPreferences;
    const-string v4, "ghost_preview_enabled"
    const/4 v5, 0x1
    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :ghost_label_disabled
    const-string v3, "幽灵透视：已开启"
    goto :ghost_label_done
    :ghost_label_disabled
    const-string v3, "幽灵透视：已关闭"
    :ghost_label_done
    filled-new-array {v1, v2, v3}, [Ljava/lang/String;""")

    smali = replace_method(smali,
        "synthetic lambda$showCalibrationMenu$1$cn-crtracker-Overlay(Landroid/content/DialogInterface;I)V",
        """    .locals 2
    if-eqz p2, :ghost_calibrate
    const/4 v0, 0x1
    if-eq p2, v0, :ghost_cancel
    const/4 v0, 0x2
    if-ne p2, v0, :ghost_done
    iget-object v0, p0, Lcn/crtracker/Overlay;->preferences:Landroid/content/SharedPreferences;
    const-string v1, "ghost_preview_enabled"
    const/4 p2, 0x1
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result p2
    xor-int/lit8 p2, p2, 0x1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-direct {p0}, Lcn/crtracker/Overlay;->applyGhostPreviewVisibility()V
    goto :ghost_done
    :ghost_calibrate
    iget-object v0, p0, Lcn/crtracker/Overlay;->arenaSurface:Lcn/crtracker/ArenaPlacementSurface;
    invoke-virtual {v0}, Lcn/crtracker/ArenaPlacementSurface;->beginCalibration()V
    goto :ghost_done
    :ghost_cancel
    iget-object v0, p0, Lcn/crtracker/Overlay;->arenaSurface:Lcn/crtracker/ArenaPlacementSurface;
    invoke-virtual {v0}, Lcn/crtracker/ArenaPlacementSurface;->cancelCalibration()V
    :ghost_done
    return-void""")

    helper = """.method private applyGhostPreviewVisibility()V
    .locals 3
    iget-object v0, p0, Lcn/crtracker/Overlay;->arenaSurface:Lcn/crtracker/ArenaPlacementSurface;
    if-eqz v0, :ghost_apply_done
    iget-object v1, p0, Lcn/crtracker/Overlay;->preferences:Landroid/content/SharedPreferences;
    const-string v2, "ghost_preview_enabled"
    const/4 p0, 0x1
    invoke-interface {v1, v2, p0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result p0
    if-eqz p0, :ghost_apply_hidden
    const/4 v1, 0x0
    goto :ghost_apply_set
    :ghost_apply_hidden
    const/16 v1, 0x8
    :ghost_apply_set
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :ghost_apply_done
    return-void
.end method

"""
    insert_before = ".method private showCalibrationMenu()V"
    assert smali.count(insert_before) == 1
    return smali.replace(insert_before, helper + insert_before)


def patch_bridge(smali: str, session_probe: bool = False, snapshot_log: bool = False) -> str:
    # Constructor: keep all panel setup but never instantiate LicenseGate.
    constructor_call = "    .line 248\n    invoke-direct {p0}, Lcn/crtracker/Overlay;->createLicenseGate()V"
    replacement = """    .line 248
    # Local mode does not create an authorization session.
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcn/crtracker/Overlay;->licenseValid:Z
    const-string v0, ""
    iput-object v0, p0, Lcn/crtracker/Overlay;->licenseExpiry:Ljava/lang/String;
    const/4 v0, 0x0
    iput-object v0, p0, Lcn/crtracker/Overlay;->licenseGate:Lcn/crtracker/LicenseGate;"""
    if session_probe:
        replacement = """    .line 248
    invoke-direct {p0}, Lcn/crtracker/Overlay;->createLicenseGate()V
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcn/crtracker/Overlay;->licenseValid:Z
    const-string v0, ""
    iput-object v0, p0, Lcn/crtracker/Overlay;->licenseExpiry:Ljava/lang/String;"""
    count = smali.count(constructor_call)
    assert count == 1, f"Unexpected constructor authorization call count: {count}"
    smali = smali.replace(constructor_call, replacement)

    smali = replace_method(
        smali,
        "private static verifiedNativeUpdate(Landroid/app/Activity;)Ljava/io/File;",
        "    .locals 1\n    const/4 v0, 0x0\n    return-object v0",
    )
    smali = replace_method(smali, "private showLicenseLogin()V", "    .locals 0\n    return-void")
    smali = replace_method(smali, "private showStartupAnnouncement()V", "    .locals 0\n    return-void")
    if not session_probe:
        smali = replace_method(smali, "private createLicenseGate()V", "    .locals 0\n    return-void")
    smali = replace_method(
        smali,
        "private submitLicenseLogin(Landroid/widget/EditText;)V",
        "    .locals 0\n    return-void",
    )

    smali = replace_method(
        smali,
        "protected onAttachedToWindow()V",
        """    .locals 2
    invoke-super {p0}, Lcn/crtracker/CaptureProtectedSurface;->onAttachedToWindow()V
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcn/crtracker/Overlay;->attached:Z
    iput-boolean v0, p0, Lcn/crtracker/Overlay;->licenseValid:Z
    invoke-static {v0}, Lcn/crtracker/Overlay;->nativeActive(Z)V
    invoke-virtual {p0, p0}, Lcn/crtracker/Overlay;->post(Ljava/lang/Runnable;)Z
    return-void""",
    )

    smali = replace_method(
        smali,
        "protected onWindowVisibilityChanged(I)V",
        """    .locals 1
    invoke-super {p0, p1}, Lcn/crtracker/CaptureProtectedSurface;->onWindowVisibilityChanged(I)V
    sget-boolean v0, Lcn/crtracker/Overlay;->loaded:Z
    if-eqz v0, :cond_done
    iget-boolean v0, p0, Lcn/crtracker/Overlay;->attached:Z
    if-eqz v0, :cond_done
    if-nez p1, :cond_hidden
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcn/crtracker/Overlay;->licenseValid:Z
    invoke-static {v0}, Lcn/crtracker/Overlay;->nativeActive(Z)V
    goto :cond_done
    :cond_hidden
    const/4 v0, 0x0
    invoke-static {v0}, Lcn/crtracker/Overlay;->nativeActive(Z)V
    :cond_done
    return-void""",
    )

    smali = replace_method(
        smali,
        "public run()V",
        """    .locals 6
    iget-boolean v0, p0, Lcn/crtracker/Overlay;->attached:Z
    if-eqz v0, :cond_done
    const-wide/16 v0, 0x64
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    iget-wide v4, p0, Lcn/crtracker/Overlay;->mainSnapshotPoll:J
    sub-long/2addr v2, v4
    cmp-long v2, v2, v0
    if-ltz v2, :cond_refresh_done
    invoke-static {}, Lcn/crtracker/Overlay;->nativeSnapshot()Ljava/lang/String;
    move-result-object v2
    iget-object v3, p0, Lcn/crtracker/Overlay;->lastSnapshot:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :cond_same
    goto :cond_parse
    :cond_same
    iput-object v2, p0, Lcn/crtracker/Overlay;->lastSnapshot:Ljava/lang/String;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v4
    iput-wide v4, p0, Lcn/crtracker/Overlay;->snapshotChanged:J
    :cond_parse
    new-instance v3, Lorg/json/JSONObject;
    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    iput-object v3, p0, Lcn/crtracker/Overlay;->state:Lorg/json/JSONObject;
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    iput-wide v2, p0, Lcn/crtracker/Overlay;->mainSnapshotPoll:J
    :cond_refresh_done
    invoke-direct {p0}, Lcn/crtracker/Overlay;->logOpponentSelection()V
    invoke-direct {p0}, Lcn/crtracker/Overlay;->resizePanel()V
    invoke-direct {p0}, Lcn/crtracker/Overlay;->clampPosition()V
    invoke-virtual {p0}, Lcn/crtracker/Overlay;->invalidate()V
    invoke-virtual {p0, p0, v0, v1}, Lcn/crtracker/Overlay;->postDelayed(Ljava/lang/Runnable;J)Z
    :cond_done
    return-void""",
    )

    if snapshot_log:
        anchor = "    :cond_same\n    iput-object v2, p0, Lcn/crtracker/Overlay;->lastSnapshot:Ljava/lang/String;"
        logged = "    :cond_same\n    const-string v3, \"TrackerSnapshot\"\n    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I\n    iput-object v2, p0, Lcn/crtracker/Overlay;->lastSnapshot:Ljava/lang/String;"
        assert smali.count(anchor) == 1
        smali = smali.replace(anchor, logged)
    update_call = "    invoke-static {v1}, Lcn/crtracker/Overlay;->nativeCheckForUpdate(Ljava/lang/String;)V"
    assert smali.count(update_call) == 1
    smali = smali.replace(update_call, "    # Local mode does not fetch native updates.")
    return patch_ghost_preview(smali)


def patch_announcement(smali: str) -> str:
    """Make the optional announcement helper inert as a second guard."""
    smali = smali.replace(
        '.field private static final ENDPOINT:Ljava/lang/String; = "https://143.92.51.13:5077/api/v1/public-config"',
        '.field private static final ENDPOINT:Ljava/lang/String; = ""',
    )
    smali = replace_method(
        smali,
        "private fetch()Ljava/lang/String;",
        '    .locals 1\n    const-string v0, ""\n    return-object v0',
    )
    smali = replace_method(
        smali,
        "start(Lcn/crtracker/LicenseAnnouncement$Listener;)V",
        "    .locals 0\n    return-void",
    )
    return smali


def build(source: Path, output: Path, java: Path, apktool: Path, work: Path,
          native_candidate: Path | None = None, session_probe: bool = False,
          font_donor: Path | None = None, identity_probe: bool = False,
          snapshot_log: bool = False) -> dict:
    source = source.resolve()
    output = output.resolve()
    assert source != output, "Refusing to replace the source APK"
    work.mkdir(parents=True, exist_ok=True)
    patched = work / "patched"
    patched.mkdir(exist_ok=True)
    mini = work / "bridge-input.apk"
    decoded = work / "bridge-decoded"

    with zipfile.ZipFile(source) as apk:
        with zipfile.ZipFile(mini, "w") as target:
            target.writestr("classes.dex", apk.read("assets/crtracker/bridge.dex"))
            target.writestr("AndroidManifest.xml", apk.read("AndroidManifest.xml"))
            target.writestr("resources.arsc", apk.read("resources.arsc"))
        original_native = apk.read("assets/crtracker/libcrtracker.so")
        native = native_candidate.read_bytes() if native_candidate else patch_native(original_native)
        assert native != original_native or native_candidate is None, "Native candidate must differ from source"

    subprocess.run([str(java), "-jar", str(apktool), "d", "-r", "-f", "-o", str(decoded), str(mini)], check=True)
    overlay = decoded / "smali/cn/crtracker/Overlay.smali"
    overlay.write_text(patch_bridge(overlay.read_text(encoding="utf-8"), session_probe, snapshot_log), encoding="utf-8")
    if identity_probe:
        assert session_probe, "Identity probe requires a native session"
        gate = decoded / "smali/cn/crtracker/LicenseGate.smali"
        contents = gate.read_text(encoding="utf-8")
        anchor = "    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;\n\n    move-result-object p1"
        replacement = anchor + "\n\n    new-instance v0, Lcn/crtracker/TraceContext;\n\n    invoke-direct {v0, p1}, Lcn/crtracker/TraceContext;-><init>(Landroid/content/Context;)V\n\n    move-object p1, v0"
        assert contents.count(anchor) == 1
        gate.write_text(contents.replace(anchor, replacement), encoding="utf-8")
        for name in ("TraceContext.smali", "TracePackageManager.smali"):
            donor = ROOT / "probe-gate-decoded/smali/cn/crtracker" / name
            shutil.copyfile(donor, decoded / "smali/cn/crtracker" / name)
    announcement = decoded / "smali/cn/crtracker/LicenseAnnouncement.smali"
    announcement.write_text(patch_announcement(announcement.read_text(encoding="utf-8")), encoding="utf-8")
    mini_output = work / "bridge-output.apk"
    subprocess.run([str(java), "-jar", str(apktool), "b", "-f", "-o", str(mini_output), str(decoded)], check=True)
    with zipfile.ZipFile(mini_output) as apk:
        bridge = apk.read("classes.dex")

    (patched / "bridge.dex").write_bytes(bridge)
    (patched / "libcrtracker.so").write_bytes(native)
    changes = {
        "assets/crtracker/bridge.dex": bridge,
        "assets/crtracker/libcrtracker.so": native,
    }
    font_name = "assets/font/ClashRoyaleZH-Regular.ttf"
    font_info = None
    if font_donor:
        with zipfile.ZipFile(font_donor) as donor:
            font_info = copy.copy(donor.getinfo(font_name))
            changes[font_name] = donor.read(font_name)

    output.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(source) as src, zipfile.ZipFile(output, "w", allowZip64=True) as dst:
        source_names = set(src.namelist())
        for info in src.infolist():
            if re.match(r"META-INF/(?:[^/]+\.(?:SF|RSA|DSA|EC)|MANIFEST\.MF)$", info.filename, re.I):
                continue
            metadata = copy.copy(info)
            if info.filename in changes:
                dst.writestr(metadata, changes[info.filename])
            else:
                with src.open(info) as reader, dst.open(metadata, "w") as writer:
                    shutil.copyfileobj(reader, writer, 1024 * 1024)
        if font_info and font_name not in source_names:
            dst.writestr(font_info, changes[font_name])

    report = {
        "source": str(source),
        "output": str(output),
        "source_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
        "output_sha256": hashlib.sha256(output.read_bytes()).hexdigest(),
        "changed": {
            name: {"bytes": len(data), "sha256": hashlib.sha256(data).hexdigest()}
            for name, data in changes.items()
        },
    }
    print(json.dumps(report, ensure_ascii=False, indent=2))
    return report


def verify_archive(source: Path, output: Path, work: Path) -> dict:
    expected = {"assets/crtracker/bridge.dex", "assets/crtracker/libcrtracker.so"}
    optional_added = {"assets/font/ClashRoyaleZH-Regular.ttf"}

    def signature(name: str) -> bool:
        return bool(re.match(r"META-INF/(?:[^/]+\.(?:SF|RSA|DSA|EC)|MANIFEST\.MF)$", name, re.I))

    def digest(stream) -> str:
        h = hashlib.sha256()
        while chunk := stream.read(1024 * 1024):
            h.update(chunk)
        return h.hexdigest()

    changed, unchanged = [], 0
    with zipfile.ZipFile(source) as src, zipfile.ZipFile(output) as dst:
        original_names = {n for n in src.namelist() if not signature(n)}
        candidate_names = {n for n in dst.namelist() if not signature(n)}
        assert original_names <= candidate_names, "Unexpected removed content"
        assert candidate_names - original_names <= optional_added, "Unexpected added content"
        for name in sorted(original_names):
            with src.open(name) as a, dst.open(name) as b:
                left, right = digest(a), digest(b)
            if left == right:
                unchanged += 1
            else:
                changed.append(name)
                assert name in expected, f"Unexpected content change: {name}"
        for name in expected:
            assert dst.read(name) == (work / "patched" / Path(name).name).read_bytes()
    result = {"unchanged_entries": unchanged, "changed_entries": changed,
              "added_entries": sorted(candidate_names - original_names)}
    print(json.dumps(result, ensure_ascii=False, indent=2))
    return result


def transplant(source: Path, donor: Path, output: Path, bridge_candidate: Path | None = None) -> dict:
    """Test whether the previously working offline tracker loads with a newer game."""
    source, donor, output = source.resolve(), donor.resolve(), output.resolve()
    assert len({source, donor, output}) == 3, "Source, donor, and output must differ"
    library_names = (
        "assets/crtracker/bridge.dex",
        "assets/crtracker/libcrtracker.so",
        "assets/crtracker/libcrcapture.so",
    )
    font_name = "assets/font/ClashRoyaleZH-Regular.ttf"
    with zipfile.ZipFile(donor) as old:
        changes = {name: old.read(name) for name in (*library_names, font_name)}
        font_info = copy.copy(old.getinfo(font_name))
    if bridge_candidate is not None:
        with zipfile.ZipFile(bridge_candidate) as bridge_apk:
            changes["assets/crtracker/bridge.dex"] = bridge_apk.read("classes.dex")
    output.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(source) as src, zipfile.ZipFile(output, "w", allowZip64=True) as dst:
        original_names = set(src.namelist())
        assert all(name in original_names for name in library_names)
        for info in src.infolist():
            if re.match(r"META-INF/(?:[^/]+\.(?:SF|RSA|DSA|EC)|MANIFEST\.MF)$", info.filename, re.I):
                continue
            metadata = copy.copy(info)
            if info.filename in changes:
                dst.writestr(metadata, changes[info.filename])
            else:
                with src.open(info) as reader, dst.open(metadata, "w") as writer:
                    shutil.copyfileobj(reader, writer, 1024 * 1024)
        if font_name not in original_names:
            dst.writestr(font_info, changes[font_name])
    result = {"source": str(source), "donor": str(donor), "output": str(output),
              "bridge_candidate": str(bridge_candidate) if bridge_candidate else None,
              "changed": list(library_names), "added": [font_name] if font_name not in original_names else [],
              "sha256": hashlib.sha256(output.read_bytes()).hexdigest()}
    print(json.dumps(result, ensure_ascii=False, indent=2))
    return result


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("command", choices=["build", "verify", "transplant"])
    parser.add_argument("source", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--java", type=Path)
    parser.add_argument("--apktool", type=Path)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--native-candidate", type=Path)
    parser.add_argument("--font-donor", type=Path)
    parser.add_argument("--identity-probe", action="store_true")
    parser.add_argument("--snapshot-log", action="store_true")
    parser.add_argument("--donor-apk", type=Path)
    parser.add_argument("--bridge-candidate", type=Path)
    parser.add_argument("--session-probe", action="store_true")
    args = parser.parse_args()
    if args.command == "build":
        assert args.java and args.apktool, "build requires --java and --apktool"
        build(args.source, args.output, args.java, args.apktool, args.work,
              args.native_candidate, args.session_probe, args.font_donor,
              args.identity_probe, args.snapshot_log)
    elif args.command == "verify":
        verify_archive(args.source, args.output, args.work)
    else:
        assert args.donor_apk, "transplant requires --donor-apk"
        transplant(args.source, args.donor_apk, args.output, args.bridge_candidate)


if __name__ == "__main__":
    main()

