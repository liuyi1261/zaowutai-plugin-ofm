# 上游与打包说明

- 上游项目：Our Free Model（OFM）— `Ebony-Vinyl/dsh-our-free-model`
- 上游版本：`3.2.6`，GitHub Release/tag：`v3.2.6`（https://github.com/Ebony-Vinyl/dsh-our-free-model/releases/tag/v3.2.6）
- 打包来源：本机官方安装 `%LOCALAPPDATA%\Our Free Model`（桌面版 v3.2.6）中的 `service/` 与 `runtime/`；另加官方 **Bun v1.4.5** Windows x64 运行时（<https://github.com/oven-sh/bun/releases/tag/bun-v1.4.5>，`bun-windows-x64.zip`，SHA-256 与 OFM 的 `packages/local-hub/runtime/bun.mjs` 固定值 `815ab45e…de30` 一致）。
- 打包改动：**未修改 OFM、Node 或 Bun 的源码/二进制**。仅新增 `plugin.json`、文档、许可/来源说明与构建脚本；插件清单通过 `service.packages.standalone.cli.mjs` 以独立无界面服务方式启动 OFM（端口 18950、独立数据目录 `<userData>/plugin_data/liuyi1261.ofm/ofm`）。
- 运行环境：`plugin.json` 的 `service.env` 设置 `OUR_FREE_MODEL_BUN={plugin_dir}/runtime/bun.exe`。原因：OFM v3.2.6 的 OpenCode 免费车道推理会调用本机 Bun；没有 Bun 的新机器所有默认免费模型会 502（`OpenCode 免费车道推理需要本机 Bun`）。把 Bun 打进来并由环境变量指到自带文件，买家全新机器不用另装 Bun / Node。
- 启动命令：`runtime/node.exe service/packages/standalone/cli.mjs --port 18950 --data-dir <userData>/plugin_data/liuyi1261.ofm/ofm`（实际由宿主从插件目录启动，并注入 `OUR_FREE_MODEL_BUN`）
- 健康检查：`GET http://127.0.0.1:18950/health`
- 插件从 OFM 生成的 `settings.json` 的 `forwardKey` 读取 API Key，并在造物台文本模型档里登记：
  - `ofm.connector.recommended` → `combo:recommended-free`
  - `ofm.connector.deepseek-flash` → `deepseek-v4.1-flash-free`
- 旧手动连接方式（`p_234111` / `p_234112`，base `http://127.0.0.1:18900/v1`）会由插件的 `legacy_ids` 自动接管替换；旧 OFM 桌面及其 `%USERPROFILE%\.our-free-model` 数据不由本插件使用或删除。
- 本插件不包含 OFM 桌面 GUI（`ofm-desktop.exe`）和卸载器，只带独立服务与运行时（Node + Bun）；也不包含任何用户 OFM 数据。
- 本仓库不重复镜像 OFM 源码/二进制；对应的 OFM 源码以官方仓库 `v3.2.6` tag 与官方源码包为准（见上方 Release 链接）。Release 里的插件 zip 直接打包自官方安装包，`service/` 未修改。
