# ZeehoX Release

「ZeehoX 投屏」是 **HarmonyOS NEXT** 应用，把手机画面投到 ZEEHO 仪表，不需要登录。
本仓库发布安装包，并提供下载与安装说明。

在线页面：<https://zeehox.github.io/zeehox-release/>

- 应用：「ZeehoX 投屏」，包名 / bundle：`com.arter.zeehox.cast`
- 当前版本：v1.0.6（`versionCode` 73）
- **已签名包**（开发者调试签名，只能装在已登记 UDID 的手机上）：
  [`zeehox-cast-1.0.6.hap`](./zeehox-cast-1.0.6.hap)，约 2.7 MB，
  SHA-256 `c97b6b2e9c22d845452fef3ae3180d1f6a81bcd4cd037f197fea95ef56539395`
- **未签名包**（不能直接安装，给能自行签名的人）：
  [`zeehox-cast-1.0.6-unsigned.hap`](./zeehox-cast-1.0.6-unsigned.hap)，约 2.6 MB，
  SHA-256 `1b4e05c7d64e40d5cd6b469c03251d5acefe56c1d3413537e230dddbc40b9bba`

两个包内容相同，下载时按文件名区分。未签名包用 `hdc install` 会失败，需要先自行签名。

## 安装方式

下载页和 [安装说明](https://zeehox.github.io/zeehox-pages/install.html) 按方式分成四个标签：开发者已签名包、手机上用 hokit、团队成员自行签名、自己的包名。

### 开发者已签名包

华为调试签名只能装在签名时已登记 UDID 的手机上：

1. 手机打开开发者模式和 USB 调试，用 `hdc shell bm get --udid` 查出 UDID；
2. 把 UDID 私信发给开发者（抖音 ID `79107510411`，或邮件）；
3. 开发者把你的 UDID 加入白名单，**重新签名并重新发布已签名包**；
4. 下载**重新发布后的已签名包**再安装。

第 3 步完成之前下载的已签名包，无论版本号是否相同都装不上（提示签名或设备校验失败）。
未签名包不受这次重新发布影响，但它本身不能安装。

### 手机上用 hokit

没有电脑时，可以全程在手机上完成：

1. 手机打开开发者模式（设置 → 关于本机 → 连续点击「软件版本」约 7 次）；
2. 在手机浏览器里下载未签名包 [`zeehox-cast-1.0.6-unsigned.hap`](./zeehox-cast-1.0.6-unsigned.hap)；
3. 打开 hokit，用你自己的华为账号登录；
4. 在 hokit 里选中这个未签名包，按提示签名并安装。

不用把 UDID 发给开发者。已签名包用 hokit 重新签名也装不上，只用未签名包。
`com.arter.zeehox.cast` 已登记在本开发者账号下。hokit 若提示包名被占用并改用别的包名，因为编译后的代码里也写着原包名，装上后能否打开**尚未验证**。
详细步骤见 [安装说明 · 手机上用 hokit](https://zeehox.github.io/zeehox-pages/install.html#hokit)。

### 团队成员自行签名

未签名包：<https://zeehox.github.io/zeehox-release/zeehox-cast-1.0.6-unsigned.hap>

自行签名需要同时具备：

- 调试证书链 `.cer`、私钥库 `.p12` 和密钥别名；
- 调试 Profile `.p7b`，包名必须是 `com.arter.zeehox.cast`，设备列表必须包含这台手机的 UDID；
- Command Line Tools 里的 `hap-sign-tool.jar`。

`com.arter.zeehox.cast` 已登记在本开发者的应用下。其他人自己的华为账号通常申请不到同一包名的调试 Profile。只有已加入本应用所在 AppGallery Connect 团队、并且能为这个包名申请调试 Profile 的人，才能签这份未签名包。以后只更新自己的 Profile 并重签，不必等开发者重新发包。

签名示例（密码放在环境变量里，不要写进仓库）：

```bash
export HAP_SIGN_TOOL="$HOME/command-line-tools/sdk/default/openharmony/toolchains/lib/hap-sign-tool.jar"
export KEYSTORE=./my.p12
export ALIAS=debugKey
export CERT=./my.cer
export PROFILE=./my.p7b
export KEYSTORE_PWD='你的密钥库密码'
export KEY_PWD='你的密钥密码'
./sign-self.sh zeehox-cast-1.0.6-unsigned.hap zeehox-cast-1.0.6-selfsigned.hap
hdc install -r zeehox-cast-1.0.6-selfsigned.hap
```

`.cer` 需要是证书链。如果签名工具提示 Profile 证书必须是证书链，请改用下载调试证书时得到的完整链文件。

### 自己的包名

要用自己的华为账号签名时，不能签现在发布的包。需要源码，把 `harmony-shell/AppScope/app.json5` 的包名改成自己的后重新构建，再用自己账号下的调试 Profile 签名。源码仓库目前未公开。只改未签名包里的配置文件不够。

## 安装概述（命令行侧载）

鸿蒙应用正式分发走华为应用市场（AppGallery）。在**开发者模式**设备上，可用命令行工具 `hdc` 侧载安装已签名的 `.hap`。
未签名包会被系统拒绝。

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
hdc list targets                              # 确认设备已连接
hdc install -r zeehox-cast-1.0.6.hap          # 安装已签名包，或你自己签好的包
hdc uninstall com.arter.zeehox.cast           # 卸载
```
多设备用 `hdc -t <序列号> install -r zeehox-cast-1.0.6.hap`。

完整图文见在线页面：<https://zeehox.github.io/zeehox-release/>
安装教程：<https://zeehox.github.io/zeehox-pages/install.html>
连接方式与排查（含导出日志）：<https://zeehox.github.io/zeehox-pages/help.html>

开发者 arter · arterforyou1206@gmail.com

## 隐私政策

公开页：<https://zeehox.github.io/zeehox-release/privacy.html>
