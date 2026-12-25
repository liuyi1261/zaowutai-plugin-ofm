# 第三方组件与许可声明（OFM 接入插件）

本插件是**造物台作者（liuyi1261）维护的独立适配插件**，不是 Our Free Model（OFM）官方发布，也不代表 OFM 作者认可。
本插件没有修改 OFM 的代码；只是把 OFM v3.2.6 的独立服务与运行时打包（另带 Bun 运行时代替新机器单独安装 Bun），并增加造物台插件清单/模型档接入配置。

## 1. Our Free Model（OFM）
- 项目：Ebony-Vinyl / dsh-our-free-model
- 来源：https://github.com/Ebony-Vinyl/dsh-our-free-model （tag `v3.2.6`）
- 本插件打包：`service/`（OFM standalone 服务 v3.2.6，原样）、`runtime/node.exe`（Node.js v22.24.0 运行时，原样）、`runtime/bun.exe`（Bun v1.4.5 运行时，原样）
- **OFM 自有代码：MIT License**，完整文本见 `licenses/OFM-LICENSE.txt`（与 `service/LICENSE` 相同）。
- OFM 的自有代码是 MIT；但随 OFM 分发还包含第三方组件，README 说明包括 **GPL-3.0、AGPL-3.0-only、Apache-2.0** 等。相应许可证全文和来源记录已随 OFM 包保留在 `service/LICENSE`、`licenses/OFM-LICENSE.txt`、`service/vendor/`、`service/packages/` 等原位置；本插件没有移除或替换这些文件。
- OFM 完整源码可从上游仓库 `v3.2.6` tag 或 Releases 源码包获取；本仓库不重复镜像 OFM 源码/二进制，Release zip 的 `service/` 取自官方安装包、未修改。若上游条款要求对应源码，请以上游 `v3.2.6` tag 源码为准。
- OFM 的第三方声明：`licenses/OFM-THIRD_PARTY_NOTICES.txt`（与 `service/THIRD_PARTY_NOTICES.txt` 相同）。

## 2. Node.js 运行时
- 版本：v22.24.0（win32 x64；`runtime/version.json`）。
- Node.js 以 MIT 许可发布；许可证全文见 `licenses/NODE-LICENSE.txt`（与 `runtime/LICENSE` 相同）；其中包含 Node 所用第三方组件的许可声明。
- 源码/发布：https://nodejs.org / https://github.com/nodejs/node

## 3. Bun 运行时（OpenCode 免费车道依赖）
- 版本：Bun v1.4.5（win32 x64；`runtime/bun.exe`，取自官方 `bun-windows-x64.zip`）。
- 来源/发布：https://github.com/oven-sh/bun/releases/tag/bun-v1.4.5
- Bun 本身以 MIT 许可发布；官方二进制静态链接 JavaScriptCore（WebKit，LGPL-2）等第三方组件。完整许可说明见 `licenses/BUN-LICENSE.md`（取自 Bun `bun-v1.4.5` 的 `LICENSE.md`）。
- 本插件用 `service.env.OUR_FREE_MODEL_BUN` 将 OFM 指向自带 `runtime/bun.exe`；未修改 Bun 二进制，不将其用于除运行 OFM 免费车道以外的用途。

## 4. 插件封装文件（本仓库原创部分）
- `plugin.json`、`README.md`、`UPSTREAM.md`、`build-release.ps1`、本声明等由 liuyi1261 编写，采用根 `LICENSE` 的 MIT 许可。
- 这些封装文件不改变被捆绑的 OFM/Node/Bun/第三方组件的原许可；如本声明与上游许可文本有冲突，以上游许可文本为准。

## 5. 需要用户知道的使用边界
- OFM 的免费模型来自第三方渠道/账号，清单、额度、稳定性和可用性由 OFM 与上游服务决定，本插件不保证持续免费/可用。
- 请求会经 OFM 转发给相应模型提供方；请勿发送密码、密钥、隐私或敏感数据。使用即表示遵守 OFM 及所用模型服务的条款。
- 本插件不含任何人的账号、Cookie、`forwardKey` 或 OFM 用户数据；首次启动会在造物台自己的插件数据目录下生成新的 OFM 本地配置。
