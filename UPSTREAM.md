# 上游与打包说明

- 上游项目：Our Free Model（OFM）— `Ebony-Vinyl/dsh-our-free-model`
- 上游版本：`3.2.6`，GitHub Release/tag：`v3.2.6`（https://github.com/Ebony-Vinyl/dsh-our-free-model/releases/tag/v3.2.6）
- 打包来源：本机官方安装 `%LOCALAPPDATA%\Our Free Model`（桌面版 v3.2.6）中的 `service/` 与 `runtime/`。
- 打包改动：**未修改 OFM 或 Node 的源码/二进制**。仅新增 `plugin.json`、文档、许可/来源说明与构建脚本；插件清单通过 `service.packages.standalone.cli.mjs` 以独立无界面服务方式启动 OFM（端口 18950、独立数据目录 `<userData>/plugin_data/liuyi1261.ofm/ofm`）。
- 启动命令：`runtime/node.exe service/packages/standalone/cli.mjs --port 18950 --data-dir <userData>/plugin_data/liuyi1261.ofm/ofm`
- 健康检查：`GET http://127.0.0.1:18950/health`
- 插件从 OFM 生成的 `settings.json` 的 `forwardKey` 读取 API Key，并在造物台文本模型档里登记：
  - `ofm.connector.recommended` → `combo:recommended-free`
  - `ofm.connector.deepseek-flash` → `deepseek-v4.1-flash-free`
- 旧手动连接方式（`p_234111` / `p_234112`，base `http://127.0.0.1:18900/v1`）会由插件的 `legacy_ids` 自动接管替换；旧 OFM 桌面及其 `%USERPROFILE%\.our-free-model` 数据不由本插件使用或删除。
- 本插件不包含 OFM 桌面 GUI（`ofm-desktop.exe`）和卸载器，只带独立服务与运行时；也不包含任何用户 OFM 数据。
- 本仓库不重复镜像 OFM 源码/二进制；对应的 OFM 源码以官方仓库 `v3.2.6` tag 与官方源码包为准（见上方 Release 链接）。Release 里的插件 zip 直接打包自官方安装包，`service/` 未修改。
