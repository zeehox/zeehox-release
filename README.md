# ZeehoX Release

ZeehoX 是 **HarmonyOS NEXT** 应用，有两个版本，可以同时安装：

| | ZeehoX 投屏 | ZeehoX 完整版 |
|---|---|---|
| 包名 | `com.arter.zeehox.cast` | `com.arter.zeehoo` |
| 当前版本 | v1.0.9（`versionCode` 76） | v0.27.0（`versionCode` 75） |
| 登录 | 不需要 | 需要极核账号（手机号验证码或导入 Token） |
| 功能 | 虚拟码表、整屏镜像、导航码表投到仪表 | 投屏全部功能，另有车况、远程控车、车辆设置、骑行记录与回放、消息、胎压、OTA 信息、NFC 钥匙、分享车辆等 |

本仓库发布安装包，并提供下载与安装说明。在线页面：<https://zeehox.github.io/zeehox-release/>

> **完整版须知**：完整版是第三方非官方客户端，与极核（ZEEHO）官方无关。它调用极核云端接口，安装包里包含访问这些接口所需的应用标识与签名密钥，任何人解开安装包都能读到。极核随时可能更换密钥或调整接口，届时登录和车辆功能会失效，直到发布新版本。使用完整版即表示你自行承担账号与车辆相关风险。只想投屏请用「ZeehoX 投屏」。

## 下载

每个版本都有两个包，内容相同，按文件名区分。已签名包是开发者调试签名，只能装在已登记 UDID 的手机上；未签名包不能直接安装，给用 hokit 或能自行签名的人。

| 文件 | 大小 | SHA-256 |
|---|---|---|
| [`zeehox-cast-1.0.9.hap`](./zeehox-cast-1.0.9.hap)（投屏版，已签名） | 约 1.9 MB | `a9632666fd6c24cbb6e73da12a2d7036ce292fe2b58f9391d99777660b0df028` |
| [`zeehox-cast-1.0.9-unsigned.hap`](./zeehox-cast-1.0.9-unsigned.hap)（投屏版，未签名） | 约 1.9 MB | `b316af3b758615b0d1657bd4e9057c9ec7031b06794ffda2f3b0fad0d95783c3` |
| [`zeehox-full-0.27.0.hap`](./zeehox-full-0.27.0.hap)（完整版，已签名） | 约 98.0 MB | `2b6a62ff0976cf54325a3de7337596a4400370ceae90d00396a31e6333daf3cd` |
| [`zeehox-full-0.27.0-unsigned.hap`](./zeehox-full-0.27.0-unsigned.hap)（完整版，未签名） | 约 97.9 MB | `c7ec8a4aee92f8388d62d1b3a684823b5dd79faff4dab9fff821cf4273d0d264` |

两个 App 启动时会读取 [`latest.json`](./latest.json) 提示新版本，也可以在 App 里手动「检查更新」。

## 更新说明

**投屏版 v1.0.9**

- 去掉高德地图组件。镜像模式不再提供高德实景导航。安装包从约 97 MB 降到约 1.9 MB。
- 导航码表的地点改用系统地图服务，路线改用 OpenStreetMap。地图放大，接近路口时提示转向。
- 码表速度会刷新。导航定位改为有新位置就更新，码表帧率提到 20。
- 以上未实车验证。

**完整版 v0.27.0**

- 导航码表改为车头朝上，位置标记改成电动车动画。
- 速度和剩余距离放到左侧卡片，不再显示电量。
- 页面说明集中到帮助页。
- 投屏页按配对、内容和导航重新排列。
- 虚拟码表开始导航时自动投屏。
- 只有投屏进行中才后台保活。
- 以上未实车验证。

**完整版 v0.26.0**

- 导航码表新增语音播报。
- 修复导航码表定位与路线偏移。
- 修复高德导航锁定后无法解锁。
- 设置项补全单位。
- 修复壁纸开关。
- 自定义按键界面重做。
- 子页面底部渐隐。
- 骑行回放移除投屏车机。
- 以上未实车验证。

**完整版 v0.25.0**

- 新增桌面卡片（1×2 / 2×2 / 2×4 / 4×4）：电量、状态、骑行与充电统计；时长自动换算为小时 / 天。
- 电池新增等效循环估算（按本机记录，不等同于电池管理系统数据）。
- 投屏导航可选电动车 / 摩托车 / 自行车；保存常用与最近地点；手机镜像导航时自动开始投屏。
- 虚拟码表导航：路口转向箭头与提示，底图优先花瓣地图。
- 高德：内置 Key 仅限开发者车辆，其他车辆请在「我的 → 系统 → 高德 Key」填写自己的 Key，可一键复制 AppID、测试 Key；骑行回放对其他车辆改为本机画轨迹。
- 停车位置地图改用华为地图。
- 修复：电池页「未保存的修改」误提示；启动崩溃问题。
- 以上未实车验证。

**完整版 v0.22.2**

- 保留高德导航。导航码表地图放大，接近路口时提示转向。
- 码表速度会刷新。导航定位改为有新位置就更新，码表帧率提到 20。
- 以上未实车验证。

**完整版 v0.22.1（首次公开）**

- 手机号验证码登录或导入 Token，可保存多个账号并切换；Token 加密保存在本机，「我的」页可复制 Token（复制前会提醒风险）。
- 车况与电量、远程控车、车辆设置、骑行记录与轨迹回放、消息、胎压、OTA 信息、NFC 钥匙、分享车辆、签到积分、主题商店。
- 投屏功能与投屏版相同，另可把骑行回放投到仪表。
- 「我的」页底部显示版本号，可手动检查更新。

## 安装方式

下载页和 [安装说明](https://zeehox.github.io/zeehox-pages/install.html) 按方式分成四个标签：开发者已签名包、手机上用 hokit、团队成员自行签名、自己的包名。

### 开发者已签名包

华为调试签名只能装在签名时已登记 UDID 的手机上。两个版本的白名单分开登记，私信时说明要装哪个版本：

1. 手机打开开发者模式和 USB 调试，用 `hdc shell bm get --udid` 查出 UDID；
2. 把 UDID 私信发给开发者（抖音 ID `79107510411`，或邮件）；
3. 开发者把你的 UDID 加入白名单，**重新签名并重新发布已签名包**；
4. 下载**重新发布后的已签名包**再安装。

第 3 步完成之前下载的已签名包，无论版本号是否相同都装不上（提示签名或设备校验失败）。
未签名包不受这次重新发布影响，但它本身不能安装。

### 手机上用 hokit

没有电脑时，可以全程在手机上完成：

1. 手机打开开发者模式（设置 → 关于本机 → 连续点击「软件版本」约 7 次）；
2. 在手机浏览器里下载对应版本的未签名包（投屏版 [`zeehox-cast-1.0.9-unsigned.hap`](./zeehox-cast-1.0.9-unsigned.hap)，完整版 [`zeehox-full-0.27.0-unsigned.hap`](./zeehox-full-0.27.0-unsigned.hap)）；
3. 打开 hokit，用你自己的华为账号登录；
4. 在 hokit 里选中这个未签名包，按提示签名并安装。

不用把 UDID 发给开发者。已签名包用 hokit 重新签名也装不上，只用未签名包。
`com.arter.zeehox.cast` 和 `com.arter.zeehoo` 都已登记在本开发者账号下。hokit 若提示包名被占用并改用别的包名，因为编译后的代码里也写着原包名，装上后能否打开**尚未验证**。
详细步骤见 [安装说明 · 手机上用 hokit](https://zeehox.github.io/zeehox-pages/install.html#hokit)。

### 团队成员自行签名

未签名包：投屏版 <https://zeehox.github.io/zeehox-release/zeehox-cast-1.0.9-unsigned.hap>，完整版 <https://zeehox.github.io/zeehox-release/zeehox-full-0.27.0-unsigned.hap>

自行签名需要同时具备：

- 调试证书链 `.cer`、私钥库 `.p12` 和密钥别名；
- 调试 Profile `.p7b`，包名必须和版本一致（投屏版 `com.arter.zeehox.cast`，完整版 `com.arter.zeehoo`），设备列表必须包含这台手机的 UDID；
- Command Line Tools 里的 `hap-sign-tool.jar`。

这两个包名都已登记在本开发者的应用下。其他人自己的华为账号通常申请不到同一包名的调试 Profile。只有已加入本应用所在 AppGallery Connect 团队、并且能为这个包名申请调试 Profile 的人，才能签这份未签名包。以后只更新自己的 Profile 并重签，不必等开发者重新发包。

签名示例（密码放在环境变量里，不要写进仓库）：

```bash
export HAP_SIGN_TOOL="$HOME/command-line-tools/sdk/default/openharmony/toolchains/lib/hap-sign-tool.jar"
export KEYSTORE=./my.p12
export ALIAS=debugKey
export CERT=./my.cer
export PROFILE=./my.p7b
export KEYSTORE_PWD='你的密钥库密码'
export KEY_PWD='你的密钥密码'
./sign-self.sh zeehox-cast-1.0.9-unsigned.hap zeehox-cast-1.0.9-selfsigned.hap
hdc install -r zeehox-cast-1.0.9-selfsigned.hap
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
hdc install -r zeehox-cast-1.0.9.hap          # 投屏版已签名包，或你自己签好的包
hdc install -r zeehox-full-0.27.0.hap         # 完整版已签名包
hdc uninstall com.arter.zeehox.cast           # 卸载投屏版
hdc uninstall com.arter.zeehoo                # 卸载完整版
```
多设备用 `hdc -t <序列号> install -r <文件名>`。

完整图文见在线页面：<https://zeehox.github.io/zeehox-release/>
安装教程：<https://zeehox.github.io/zeehox-pages/install.html>
连接方式与排查（含导出日志）：<https://zeehox.github.io/zeehox-pages/help.html>

开发者 arter · arterforyou1206@gmail.com

## 隐私政策

- 投屏版：<https://zeehox.github.io/zeehox-release/privacy.html>
- 完整版：<https://zeehox.github.io/zeehox-release/privacy-full.html>
