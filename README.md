# ZeehoX Release

ZeehoX 是专为 **HarmonyOS NEXT** 原生打造的 ZEEHO 第三方面板（ArkTS / ArkUI）。
本仓库用于发布安装包并提供下载与安装说明。在线页面：<https://zeehox.github.io/zeehox-release/>

- 应用：「ZeehoX 投屏」，包名 / bundle：`com.arter.zeehox.cast`
- 当前版本：v0.22.1（约 2.6 MB）
- 安装包：[`zeehox-cast-0.22.1.hap`](./zeehox-cast-0.22.1.hap)（也可从 Pages 页面下载），SHA-256 `cc11b46965559cadf8e40e300f40f448e2a0c6c490fd1f9282b54a0cef538cfd`。只提供已签名的包，不提供未签名包。
- **本包为调试签名**：仅能安装到已加入签名设备白名单的设备。取 UDID：`hdc shell bm get --udid`，私信开发者（抖音 ID 79107510411，或邮件）加入白名单，之后下载更新后的签名包。

## 安装概述（命令行侧载）

鸿蒙应用正式分发走华为应用市场（AppGallery）。在**开发者模式**设备上，可用命令行工具 `hdc` 侧载安装 `.hap`。
`.hap` 必须是已签名且设备信任的签名，否则系统会拒绝安装。

### 1. 设备准备
1. 开发者模式：设置 → 关于本机 → 连续点击「版本号」7 次。
2. USB 调试：设置 → 系统 → 开发者选项 → 开启「USB 调试」。
3. 数据线连接电脑，弹出授权框时点「允许」。

### 2. 安装 hdc 工具（Windows / macOS / Linux）
`hdc` 来自华为「Command Line Tools for HarmonyOS」，或随 DevEco Studio 安装。
解压后 `hdc` 位于 `command-line-tools/sdk/default/openharmony/toolchains/`，加入 `PATH` 即可。

- **Windows**：把 `toolchains` 目录加入系统 `PATH`，用 `hdc -v` 验证。
- **macOS**：`export PATH="$PATH:.../toolchains"`；`chmod +x hdc`；首次运行到「隐私与安全性」允许。
- **Linux**：同上加 `PATH` 并 `chmod +x hdc`；设备识别不到时添加 `12d1` 的 udev 规则后重新插拔。

### 3. 安装 / 卸载
```bash
hdc list targets            # 确认设备已连接
hdc install zeehox.hap      # 安装
hdc uninstall com.arter.zeehox.cast   # 卸载
```
多设备用 `hdc -t <序列号> install zeehox.hap`。

完整图文见在线页面：<https://zeehox.github.io/zeehox-release/>

开发者 arter · arterforyou1206@gmail.com
