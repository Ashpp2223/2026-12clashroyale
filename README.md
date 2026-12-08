# 记牌预判 V3.2 / 皇室战争 38.6.3（ARM 研究构建）

这是 2026-12-08 在荣耀平板 9（Android 14、ARM64）实战验证的组合 APK：游戏本体加外层记牌器。记牌器可在不输入卡密的情况下显示对手出牌、牌序、卡牌图标和圣水；原包已有“对手已提交的出牌”幽灵预告，本构建只为它增加显示开关。长按记牌浮层，在“地图落点”菜单中切换“幽灵透视”；默认开启，选择会保存。

**[下载 ARM APK（Release）](https://github.com/Ashpp2223/2026-12clashroyale/releases/download/v3.2-38.6.3-arm-2026-12-08/crtracker-v3.2-cr38.6.3-arm.apk)**

文件：`crtracker-v3.2-cr38.6.3-arm.apk`，1,548,212,072 字节

SHA-256：`fa24e6c5aa5b0530a69b31084b144b24fbc389e692f6982020e4d4e721964967`

原包为 1,543,943,965 字节（1.438 GiB），成品为 1,548,212,072 字节（1.442 GiB），实际增加 4,268,107 字节（约 4.07 MiB）。两个文件按二进制单位显示均为约 1.44 GiB；按十进制单位显示分别约为 1.544 GB 和 1.548 GB。增长主要来自为修复文字显示加入的 5,070,936 字节中文字体，重签名等变化抵消了部分增量。游戏资源仍占 APK 的绝大部分。完整 APK 作为 Release 附件分发，**不放进 Git 历史**。

## 架构状态

| 项目 | 当前状态 |
| --- | --- |
| APK 内原生 ABI | `arm64-v8a`、`armeabi-v7a` |
| 平板实战验收 | ARM64 / Android 14：记牌、牌序、图标、圣水及幽灵预告开关正常 |
| x86 / x86_64 原生适配 | 尚未实现、尚未验收 |
| 游戏 `libg.so` SHA-256 | `68a72680e19f8b74a9f9401169d1c82127b82eedcfccd5f364cbadb341f4d523` |
| 游戏 `libg.so` Build ID | `e6272f596598a61b16b812366bfb4280bb238d9c` |

在 x86 模拟器上通过 ARM 转译运行，不等于已有 x86 原生版本。x86 适配需要对应 ABI 的游戏/记牌器原生库，重新定位授权入口和对局结构；只改 ABI 目录名或复用下面的 ARM64 指令地址不会生效。游戏大版本更新也必须重新核对 Build ID、指针链、带标记指针处理和实战牌序。欢迎以可复现的版本哈希、崩溃日志和对局测试结果提交移植改动。

## 研究工具

`tools/patch_original_init.py` 记录本固定 ARM64 记牌器库的启动补丁及带标记指针修正；`tools/patch_tracker_v363.py` 记录桥接层变更和“幽灵透视”显示开关。`tools/probe-gate-decoded/` 中的两份 smali 是签名身份查询适配所需的构建输入。这里保留的是**定版补丁工具**，不是原作者的完整源码，也不包含原始 APK、签名私钥或 x86 构建。

复现 ARM 构建需要原始 `记牌预判V3.2.apk.1`（SHA-256：`f1aaa995a91b807fd8cef5b7ec896d4be576b6cb015fa3f111c726ab420ae2fb`）、Java 17、Apktool 3.0.2、Python 的 `capstone` 和 `keystone-engine`、Android SDK 的 `zipalign` 与 `apksigner`。从原始 APK 提取 `assets/crtracker/libcrtracker.so` 为 `tools/libcrtracker.so`，随后运行：

```text
python tools/patch_original_init.py --fix-tagged-self
python tools/patch_tracker_v363.py build ORIGINAL.apk.1 output-unsigned.apk \
  --java /path/to/java --apktool /path/to/apktool.jar --work build \
  --native-candidate tools/original-init-tagfix.so \
  --font-donor /path/to/font-donor.apk --session-probe --identity-probe
```

字体捐赠包只需包含 `assets/font/ClashRoyaleZH-Regular.ttf`；本页 Release APK 也可作为该参数的输入。随后用本机自有的签名密钥执行 `zipalign`、`apksigner sign` 和 `apksigner verify`。不要提交签名密钥或构建产生的大型 APK。完整定位和实战证据见[知识库记录](https://github.com/Ashpp2223/CRkonwledagebase/blob/main/research/reverse-engineering/version-revalidation.md)。
