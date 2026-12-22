# ZeehoX Release

ZeehoX 是 **HarmonyOS NEXT** 应用，有两个版本，可以同时安装：

| | ZeehoX 投屏 | ZeehoX 完整版 |
|---|---|---|
| 包名 | `com.arter.zeehox.cast` | `com.arter.zeehoo` |
| 当前版本 | v1.0.9（`versionCode` 76） | v0.27.3（`versionCode` 78） |
| 登录 | 不需要 | 需要极核账号（手机号验证码或导入 Token） |
| 功能 | 虚拟码表、整屏镜像、导航码表投到仪表 | 投屏全部功能，另有车况、远程控车、车辆设置、骑行记录与回放、消息、胎压、OTA 信息、NFC 钥匙、分享车辆等 |

本仓库发布安装包，并提供下载与安装说明。在线页面：<https://zeehox.github.io/zeehox-release/>

> **完整版须知**：完整版是第三方非官方客户端，与极核（ZEEHO）官方无关。它调用极核云端接口，安装包里包含访问这些接口所需的应用标识与签名密钥，任何人解开安装包都能读到。极核随时可能更换密钥或调整接口，届时登录和车辆功能会失效，直到发布新版本。使用完整版即表示你自行承担账号与车辆相关风险。只想投屏请用「ZeehoX 投屏」。

## 下载

每个版本都有两个包，内容相同，按文件名区分。已签名包是开发者调试签名，只能装在已登记 UDID 的手机上；未签名包不能直接安装，给用鸿蒙HDC助手或 hokit 自己签名的人。

| 文件 | 大小 | SHA-256 |
|---|---|---|
| [`zeehox-cast-1.0.9.hap`](./zeehox-cast-1.0.9.hap)（投屏版，已签名） | 约 1.9 MB | `a9632666fd6c24cbb6e73da12a2d7036ce292fe2b58f9391d99777660b0df028` |
| [`zeehox-cast-1.0.9-unsigned.hap`](./zeehox-cast-1.0.9-unsigned.hap)（投屏版，未签名） | 约 1.9 MB | `b316af3b758615b0d1657bd4e9057c9ec7031b06794ffda2f3b0fad0d95783c3` |
| [`zeehox-full-0.27.3.hap`](./zeehox-full-0.27.3.hap)（完整版，已签名） | 约 98.1 MB | `76912083f8278e0838a6d6239efe52cf1e1106d3a5e2c569ce4bd9f9e66b1ee3` |
| [`zeehox-full-0.27.3-unsigned.hap`](./zeehox-full-0.27.3-unsigned.hap)（完整版，未签名） | 约 97.9 MB | `ef8c3893ed9b93e90ce5e9949f79cc232941b98161ebde1c222ba424d3b884a2` |

两个 App 启动时会读取 [`latest.json`](./latest.json) 提示新版本，也可以在 App 里手动「检查更新」。

## 更新说明

**投屏版 v1.0.9**

- 去掉高德地图组件。镜像模式不再提供高德实景导航。安装包从约 97 MB 降到约 1.9 MB。
- 导航码表的地点改用系统地图服务，路线改用 OpenStreetMap。地图放大，接近路口时提示转向。
- 码表速度会刷新。导航定位改为有新位置就更新，码表帧率提到 20。
- 以上未实车验证。

**完整版 v0.27.3**

- 码表主题新增 ZeehoX 自己的主题源，和 ZEEWHO 官方主题源合并显示。
- 主题页新增「刷新」和「本地添加」：刷新时自动下载 ZeehoX 主题源里的新主题、更新内容有变化的已装主题；也可以选主题 zip 本地安装，本地主题不会被自动覆盖。
- 首个自制主题「赛罗 vs 贝利亚 · 极速对决」：骑行时两人赛跑，配速随机、会突然冲刺；停车判定输赢，胜者跳舞、败者抱头，累计本次投屏战绩。
- 以上未实车验证。

**完整版 v0.27.2**

- 页面改为全屏沉浸：内容和壁纸延伸到状态栏和底部导航条下面，上下滑动不再有留白。
- 首页卡片可调透明度：在「首页壁纸」里新增「卡片不透明度」滑块（30%–100%），调低后能透出壁纸。
- 以上未实车验证。

**完整版 v0.27.1**

- 镜像实景导航选电动车时，如果高德 Key 没有开通电动车导航（报 10012），会弹出提示，可一键改用自行车重新导航。
- 之后在投屏页选电动车，会提前提醒当前 Key 没有电动车导航权限。
- 安装说明新增推荐方式「鸿蒙HDC助手」。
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

下载页和 [安装说明](https://zeehox.github.io/zeehox-pages/install.html) 按方式分成三个标签：**鸿蒙HDC助手（推荐）**、Windows 电脑、手机上用 hokit。

### 鸿蒙HDC助手（推荐）

开发者做的 Android 小工具 [`harmony-hdc-helper-1.3.0.apk`](./harmony-hdc-helper-1.3.0.apk)（v1.3.0，约 8.8 MB，SHA-256 `73dfad1ee59319248ce138f41b3cb7b7b736d2e14538e33ce9f1fa85e0c01c06`）。不用电脑，但要**两台手机**：鸿蒙 NEXT 不能装 APK，助手装在另一台 Android 手机（或还能装 APK 的旧华为、荣耀手机）上，通过 WiFi 无线调试连鸿蒙手机。

1. 两台手机连同一个 WiFi，或一台开热点、另一台连上；
2. 鸿蒙手机打开开发者模式（设置 → 关于本机 → 连续点击「软件版本」约 7 次），再到「设置 → 系统 → 开发者选项」打开「无线调试」，记下 IP 和端口；
3. Android 手机打开助手，填 IP 和端口，鸿蒙手机弹出授权框时点「允许」；
4. 自己签名安装：在助手里登录自己的华为账号（没有开发者身份可点「注册华为开发者（免费）」）。完整版点「下载并安装」，下载不了点「备用链路下载并安装（GitHub，免登录）」；投屏版先下载 [`zeehox-cast-1.0.9-unsigned.hap`](./zeehox-cast-1.0.9-unsigned.hap)，再点「手动选择安装包」。助手自动申请调试证书和 Profile、签名并安装；
5. 只要 UDID：点「获取 UDID」，私信开发者后等已签名包重新发布。

`com.arter.zeehox.cast` 和 `com.arter.zeehoo` 已登记在开发者账号下，其他人的账号能否为这两个包名生成调试 Profile **尚未验证**；失败时改用 Windows 电脑安装已签名包。
详细步骤见 [安装说明 · 鸿蒙HDC助手](https://zeehox.github.io/zeehox-pages/install.html#helper)。

### Windows 电脑

华为调试签名只能装在签名时已登记 UDID 的手机上。两个版本的白名单分开登记，私信时说明要装哪个版本：

1. 鸿蒙手机打开开发者模式和 USB 调试，数据线连电脑，授权框点「允许」；
2. 到华为开发者官网下载 Windows 版「Command Line Tools for HarmonyOS」（或安装 DevEco Studio），把 `command-line-tools\sdk\default\openharmony\toolchains\` 加入 `PATH`，用 `hdc -v` 验证；
3. 用 `hdc shell bm get --udid` 查出 UDID，私信发给开发者（抖音 ID `79107510411`，或邮件）；
4. 开发者把你的 UDID 加入白名单并**重新发布已签名包**后，下载新包安装：

```bash
hdc list targets                              # 确认设备已连接
hdc install -r zeehox-cast-1.0.9.hap          # 投屏版
hdc install -r zeehox-full-0.27.3.hap         # 完整版
hdc uninstall com.arter.zeehox.cast           # 卸载投屏版
hdc uninstall com.arter.zeehoo                # 卸载完整版
```

第 4 步之前下载的已签名包，无论版本号是否相同都装不上（提示签名或设备校验失败）。未签名包本身不能直接安装。

### 手机上用 hokit

只有一台鸿蒙手机时：

1. 手机打开开发者模式；
2. 在手机浏览器里下载对应版本的未签名包（投屏版 [`zeehox-cast-1.0.9-unsigned.hap`](./zeehox-cast-1.0.9-unsigned.hap)，完整版 [`zeehox-full-0.27.3-unsigned.hap`](./zeehox-full-0.27.3-unsigned.hap)）；
3. 打开 hokit，用你自己的华为账号登录；
4. 在 hokit 里选中这个未签名包，按提示签名并安装。

已签名包用 hokit 重新签名也装不上，只用未签名包。hokit 若提示包名被占用并改用别的包名，因为编译后的代码里也写着原包名，装上后能否打开**尚未验证**。
详细步骤见 [安装说明 · 手机上用 hokit](https://zeehox.github.io/zeehox-pages/install.html#hokit)。

完整图文见在线页面：<https://zeehox.github.io/zeehox-release/>
安装教程：<https://zeehox.github.io/zeehox-pages/install.html>
连接方式与排查（含导出日志）：<https://zeehox.github.io/zeehox-pages/help.html>

开发者 arter · arterforyou1206@gmail.com

## 隐私政策

- 投屏版：<https://zeehox.github.io/zeehox-release/privacy.html>
- 完整版：<https://zeehox.github.io/zeehox-release/privacy-full.html>
