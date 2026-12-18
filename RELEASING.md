# 发布流程（手动）

本文档说明如何为 ZeehoX 发布一个新版本：打包 `.hap`、创建 GitHub Release、上传安装包、更新下载页。

## 0. 版本号

- 版本源在 `harmony-cast-only` 分支 `harmony-shell/AppScope/app.json5` 的 `versionName` / `versionCode`，投屏版单独维护，不跟随 Android / iOS 共用版本（1.0.0 / 67 起）。
- 客户端按 `versionCode` 判新：**每次发布都要升 `versionCode`**，同号会被当成同一版本。
- 本仓库的 tag 用 `v<versionName>`，例如 `v0.22.1`。

## 1. 打包 hap

在 App 工程 `harmony-shell/` 下构建（需本机 HarmonyOS SDK 环境）：

```bash
cd harmony-shell
source ~/code/harmony/watercam/scripts/env.sh
hvigorw assembleHap --mode module -p product=default -p buildMode=debug --no-daemon
```

产物：`entry/build/default/outputs/default/entry-default-signed.hap`

只发布 `harmony-cast-only` 分支构建的「ZeehoX 投屏」（`com.arter.zeehox.cast`），**不要发布 `main` 的完整版**：
完整版字节码内含官方协议凭据，`.hap` 可被反编译。安装包命名为 `zeehox-cast-<版本>.hap` 提交到本仓库根目录，由 Pages 提供下载；新版本提交后删除旧版本文件。

上传前检查字节码里没有协议凭据（输出应为空）：

```bash
unzip -p zeehox-<版本>.hap ets/modules.abc | strings | grep -E 'tapi\.zeehoev|cfmoto-x-sign|APP_SECRET|ProtocolCredentials'
```

> 当前产物是**调试签名**（default 签名配置），只能装到已加入签名设备白名单的设备。
> 换成 release 签名或改白名单后，务必重新构建、重新命名、重新发布。

## 2. 创建 GitHub Release（网页）

1. 打开 <https://github.com/zeehox/zeehox-release/releases/new>
2. **Choose a tag**：输入新 tag（如 `v0.22.1`），选 "Create new tag on publish"，Target 选 `main`
3. 填 **Release title**（如 `ZeehoX v0.22.1`）与说明（更新日志）
4. 在 **Attach binaries** 区把 `zeehox-<版本>.hap` 拖进去上传
5. 点 **Publish release**

发布后，固定下载地址：

```
https://github.com/zeehox/zeehox-release/releases/download/v<版本>/zeehox-<版本>.hap
```

`/releases/latest` 始终指向最新 Release。

### 命令行方式（可选，需 token）

有 `repo` 权限的 PAT 后：

```bash
export GH_TOKEN=ghp_xxx
gh release create v0.22.1 zeehox-0.22.1.hap -t "ZeehoX v0.22.1" -n "更新日志…"
```

token 在 <https://github.com/settings/tokens/new> 生成（勾 `repo`，组织开了 SSO 需 Authorize `zeehox`）；用完到 <https://github.com/settings/tokens> 撤销。

## 3. 更新下载页

把 `index.html` 和 `README.md` 里的：

- 版本号、文件大小
- 下载按钮链接（指向仓库内 `./zeehox-cast-<版本>.hap`）与 SHA-256
- 若签名/白名单有变，更新说明文字

改完提交并推送 `main`，GitHub Pages 会自动重建。

## 4. 设备白名单（调试签名分发）

让别人能安装，需要把每台设备的 UDID 加入签名 profile 的设备列表：

1. 对方设备连电脑，执行 `hdc shell bm get --udid`，把输出发给你
2. 在 AppGallery Connect 的调试证书 / profile 的设备列表里添加该 UDID（上限约 100 台）
3. 用更新后的 profile 重新签名、重新构建 hap，按上面流程重新发布

---
开发者 arter · arterforyou1206@gmail.com
