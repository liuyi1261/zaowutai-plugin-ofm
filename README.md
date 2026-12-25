# 造物台插件 · OFM 接入（Our Free Model）

这是造物台（Creation Studio）的**独立服务插件**，由造物台作者 liuyi1261 维护、独立开源发布，**不是 Our Free Model 官方发布**。

它把 [Our Free Model（OFM）](https://github.com/Ebony-Vinyl/dsh-our-free-model) v3.2.6 的本地免费模型网关打包进造物台：安装插件 → 自动启动 OFM 无界面服务 → 自动在造物台登记两个 OFM 文本模型档 → 自动切换到推荐组合。用户不需要再手动填 `http://127.0.0.1:18900/v1` 和 `forwardKey`，也**不需要另外安装 Bun**（插件自带 Bun 1.4.5 运行时）。

## 安装

需要造物台支持**服务插件（插件宿主 v1）**的版本。两种方式任选：

1. **插件市场**：造物台 → 设置 → 插件 → 刷新插件市场 → 找到「OFM 接入（Our Free Model）」→ 安装。
2. **本地 zip**：下载本仓库 Release 的 `zaowutai-plugin-ofm-1.0.0.zip` → 设置 → 插件 → 从 zip 安装。

安装时请确认作者、许可与权限提示；服务插件会以当前用户权限运行本机程序。

## 装上之后发生什么

- 插件启动自带 OFM 服务：`http://127.0.0.1:18950`（**独立端口**；不会和你在 18900 上开的 OFM 桌面版抢端口）。
- 插件带齐免费车道依赖：Node.js v22.24.0（启动 OFM）和 Bun v1.4.5（OFM 调用免费模型时由 `OUR_FREE_MODEL_BUN` 指向插件自带的 `runtime/bun.exe`）。全新机器不需要预装 Bun / Node / OFM。
- 自动登记两个文本模型档并切到推荐档：
  - `ofm.connector.recommended`：**OFM 免费 · 推荐组合（自动换下一个）** → `combo:recommended-free`，ctx 200000（当前档）
  - `ofm.connector.deepseek-flash`：**OFM 免费 · DeepSeek V4.1 Flash** → `deepseek-v4.1-flash-free`，ctx 200000
- **旧连接方式自动升级**：旧版本机手动加的 `p_234111` / `p_234112`（base `http://127.0.0.1:18900/v1`）会被新插件档接管替换；其它模型档（云端 DeepSeek、本地 Qwen 等）不动。`llm_current`、`llm_base_url`、`llm_model` 兼容字段同步。
- 旧「Our Free Model」桌面程序不需要再为造物台开着；插件的 OFM 数据在造物台自己的数据目录里（首次启动为新配置，不复用旧桌面账号/设置）。旧的 `%USERPROFILE%\.our-free-model` 不会被本插件删除或修改；桌面版可自行停用/卸载。
- 插件停用/卸载时，插件登记的两个 OFM 档会自动移除，不会留下连不上的死档；重新启用会重新登记并启动 OFM。

## 数据与日志位置

- 插件包：`<造物台 userData>\plugins\liuyi1261.ofm\`
- 插件数据（OFM 本地配置/日志）：`<造物台 userData>\plugin_data\liuyi1261.ofm\ofm\`
- OFM 服务日志：`<造物台 userData>\plugin_data\liuyi1261.ofm\service.log`
- 卸载插件会停止服务并删除 `plugin_data\liuyi1261.ofm\`（包括其中生成的 OFM 本地配置）。

## 可用性与边界

- OFM 的免费模型来自第三方渠道/账号，**清单与可用性会变**；本插件不保证永久免费或模型始终可用。第一次启动会由 OFM 自动同步清单。
- 本插件只带 OFM 的 **standalone 服务**、Node 与 Bun 运行时，不带 OFM 桌面 GUI；不包含任何账号或密钥。默认免费车道可用性以 OFM 实测为准。
- 请求会经本机 OFM 服务转发到上游模型提供方；请遵守 OFM 与各模型服务的条款，不要发送敏感数据。
- 本插件不修改 OFM 源代码；仅做打包与造物台插件接入。

## 许可证

- 本插件封装文件：MIT（见根 `LICENSE`）。
- 打包的 **Our Free Model**：自有代码 MIT；随包第三方组件包括 GPL-3.0 / AGPL-3.0-only / Apache-2.0 等，完整文本与来源见 `licenses/OFM-LICENSE.txt`、`licenses/OFM-THIRD_PARTY_NOTICES.txt`、`service/` 原文件。**本插件不能整体只按 MIT 使用**；请按各组件许可履行义务。
- **Node.js v22.24.0** 运行时：MIT，见 `licenses/NODE-LICENSE.txt`。
- **Bun v1.4.5** 运行时（win32 x64）：Bun 本身 MIT；官方二进制静态链接 JavaScriptCore/WebKit（LGPL-2）等第三方组件，完整说明见 `licenses/BUN-LICENSE.md`；来源 <https://github.com/oven-sh/bun/releases/tag/bun-v1.4.5>。
- 完整第三方声明见 `THIRD_PARTY_NOTICES.md`；上游与打包改动见 `UPSTREAM.md`。本仓库不重复镜像 OFM 源码/二进制，对应的 OFM 源码见上游 tag `v3.2.6`（UPSTREAM 有链接）；Release 里的插件 zip 直接打包自官方 v3.2.6 安装包。

## 仓库结构

```
plugin.json                 造物台服务插件清单（schema 2 / api 1）
service/                    （仅 Release zip 内）OFM v3.2.6 standalone 服务，原样
runtime/                    node.exe + bun.exe（仅 Release zip 内）+ Node 许可/版本
licenses/                   OFM、Node、Bun、第三方许可与声明
README.md / UPSTREAM.md / THIRD_PARTY_NOTICES.md
build-release.ps1           从本机 OFM 安装复制 node.exe、从官方 Bun zip 取 bun.exe 并生成插件 zip
```

本仓库 GitHub Release 里的 `zaowutai-plugin-ofm-1.0.0.zip` 就是造物台插件市场下载的包（`plugin.json` 在 zip 根目录）。
