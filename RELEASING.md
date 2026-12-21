# 发布流程（手动）

本文档说明如何为 ZeehoX 发布一个新版本：打包 `.hap`、分别发布已签名包和未签名包、更新下载页。

## 0. 版本号

- 版本源在 `harmony-cast-only` 分支 `harmony-shell/AppScope/app.json5` 的 `versionName` / `versionCode`，投屏版单独维护，不跟随 Android / iOS 共用版本（1.0.0 / 67 起）。
- 客户端按 `versionCode` 判新：**每次发布都要升 `versionCode`**，同号会被当成同一版本。
- 若创建 GitHub Release，tag 用 `v<versionName>`，例如 `v1.0.0`。当前下载以仓库内文件和 Pages 为准；本机 `gh` 未登录时不要把 Release 下载地址写成已上线。

## 1. 打包 hap

在 App 工程 `harmony-shell/` 下构建（需本机 HarmonyOS SDK 环境）。default 产品没有配置签名时，产物是未签名包：

```bash
cd harmony-shell
source ~/code/harmony/watercam/scripts/env.sh
hvigorw assembleHap --mode module -p product=default -p buildMode=debug --no-daemon
```

产物：

- 未签名：`entry/build/default/outputs/default/entry-default-unsigned.hap`
- 若本机构建配置了签名，也可能同时出现 `entry-default-signed.hap`。对外发布的已签名包仍以本机调试 Profile 重新签名为准。

本仓库发布两个版本：

- 「ZeehoX 投屏」（`com.arter.zeehox.cast`）：从 `harmony-cast-only` 分支构建，版本号在该分支单独维护。
- 「ZeehoX 完整版」（`com.arter.zeehoo`）：从 `main` 构建。版本号由 `tools/harmony-generate.mjs` 按 `gradle.properties` 的 `webnext.versionName` / `webnext.versionCode` 生成，与 Android、网页版共用，构建时会覆盖手改的 `app.json5`。

> **完整版风险**：完整版字节码内含极核官方协议凭据（`ProtocolCredentials`），`.hap` 可被直接解包读出。是否公开发布由开发者决定（2026-12-20 起公开），下载页和完整版隐私政策必须保留风险提示。投屏版绝不能带这些凭据。

命名：

- 投屏版：`zeehox-cast-<版本>.hap`、`zeehox-cast-<版本>-unsigned.hap`
- 完整版：`zeehox-full-<版本>.hap`、`zeehox-full-<版本>-unsigned.hap`

文件都提交到本仓库根目录，由 Pages 提供下载。新版本提交后删除同一版本线的旧文件。GitHub 单个文件上限 100 MiB：两个包都依赖 `module.json5` 的 `compressNativeLibs: true` 才能压在约 97–98 MiB，超过上限时改用 GitHub Releases 存放安装包（需要先在发布机上 `gh auth login`）。

上传前检查**投屏版**两个包的字节码里没有协议凭据，也没有完整版的高德 Key（输出应为空）：

```bash
unzip -p zeehox-cast-<版本>-unsigned.hap ets/modules.abc | strings | grep -E 'tapi\.zeehoev|cfmoto-x-sign|APP_SECRET|ProtocolCredentials|2fcdd333'
```

> 当前对外已签名包是**调试签名**，只能装到已加入该 Profile 设备白名单的设备。
> 换成新的 Profile、证书或白名单后，必须重新签名已签名包，并同时更新未签名包，保证两者来自同一次构建。

## 2. 更新下载页

更新 `latest.json`：`cast` 和 `full` 两项分别填该版本的 `versionCode`、`versionName`、`note`（会显示在 App 的更新弹窗里）和 `url`（完整版填 https://www.sydxky.cn/detail.php?id=1788，投屏版填本仓库发布页）。App 启动时读取它提示新版本，`versionCode` 写错会导致不提示或反复提示。

把 `index.html` 和 `README.md` 里的：

- 版本号、文件大小
- 已签名包与未签名包各自的下载链接和 SHA-256
- 若签名/白名单有变，更新说明文字

改完提交并推送 `main`，GitHub Pages 会自动重建。

## 3. 设备白名单（已签名包）

让没有自行签名条件的人安装已签名包，需要把每台设备的 UDID 加入签名 profile 的设备列表：

1. 对方设备连电脑，执行 `hdc shell bm get --udid`，把输出发给你
2. 在 AppGallery Connect 的调试证书 / profile 的设备列表里添加该 UDID（上限约 100 台）
3. 用更新后的 profile 重新签名同一次构建的未签名包，按上面流程重新发布已签名包

能自行申请匹配 Profile 的人下载未签名包，用 [`sign-self.sh`](./sign-self.sh) 签名。Profile 的包名必须是 `com.arter.zeehox.cast`。

## 4. GitHub Release（可选）

当前 Pages 下载不依赖 GitHub Release。若以后创建 Release，已签名包和未签名包都要作为附件上传，并在说明里分开两个下载地址。

---
开发者 arter · arterforyou1206@gmail.com
