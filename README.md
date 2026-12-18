# ZeehoX Release

「ZeehoX 投屏」是 **HarmonyOS NEXT** 应用，把手机画面投到 ZEEHO 仪表，不需要登录。
本仓库用于发布安装包并提供下载与安装说明。

> **重要：鸿蒙调试安装必须先登记设备，开发者重新发包后才能安装。**
> 安装包是华为开发者调试签名，只能装在签名时已登记 UDID 的手机上：
>
> 1. 手机打开开发者模式和 USB 调试，用 `hdc shell bm get --udid` 查出 UDID；
> 2. 把 UDID 私信发给开发者（抖音 ID `79107510411`，或邮件）；
> 3. 开发者把你的 UDID 加入白名单，**重新签名并重新发包**；
> 4. 下载**重新发布后的新包**再安装。
>
> 第 3 步完成之前下载的包，无论版本号是否相同都装不上（提示签名或设备校验失败）。
在线页面：<https://zeehox.github.io/zeehox-release/>

- 应用：「ZeehoX 投屏」，包名 / bundle：`com.arter.zeehox.cast`
- 当前版本：v1.0.0（约 2.6 MB）
- 安装包：[`zeehox-cast-1.0.0.hap`](./zeehox-cast-1.0.0.hap)（也可从 Pages 页面下载），SHA-256 `8caf4ee391a87a0f9d173df57516232e29062dd1730e64c7c6dd6e74409dcbef`。只提供已签名的包，不提供未签名包。
- **本包为调试签名**：仅能安装到已加入签名设备白名单的设备。取 UDID：`hdc shell bm get --udid`，私信开发者（抖音 ID 79107510411，或邮件）加入白名单，之后下载更新后的签名包。

## 安装概述（命令行侧载）

鸿蒙应用正式分发走华为应用市场（AppGallery）。在**开发者模式**设备上，可用命令行工具 `hdc` 侧载安装 `.hap`。
`.hap` 必须是已签名且设备信任的签名，否则系统会拒绝安装。

### 1. 设备准备
1. 开发者模式：设置 → 关于本机 → 连续点击「软件版本」约 7 次，输入锁屏密码。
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

## 隐私政策

公开页：<https://zeehox.github.io/zeehox-release/privacy.html>
