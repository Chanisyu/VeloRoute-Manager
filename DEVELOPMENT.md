# 开发与贡献

[项目首页](README.md) · [用户指南](documentation/USER-GUIDE.md) · [发行手册](documentation/RELEASING.md)

## 环境与依赖

- 当前工程使用 Angular 18、TypeScript 5.4 和 Electron 30 的锁定版本。框架升级由独立变更验证。
- Node.js **22.22.3**（见 `.nvmrc`）、npm **10.9.8**。使用版本管理器切换运行环境，不要覆盖其他项目的全局环境。
- Windows 可运行 `dev.cmd`；它优先使用 `%LOCALAPPDATA%/VeloRoute-Toolchain/node-v22.22.3-win-x64/` 中的独立运行时（若已安装），否则使用终端的 Node.js。该脚本不自动下载或修改系统环境。
- 首次准备及拉取依赖更新后运行 `npm ci`，不要删除锁文件或使用 `--force`、`--legacy-peer-deps` 绕过依赖检查。
- 新增依赖必须固定版本并提交 `package.json` 与 `package-lock.json`；不要提交 `node_modules/`、`dist/`、`release/` 或测试输出。

## 应用架构

| 层 | 入口与职责 |
| --- | --- |
| Angular 应用 | [启动入口](src/main.ts)和[根组件](src/app.component.ts)管理界面切换。Standalone 组件、Signals 和 Zone.js 管理页面与状态。路由视图由根组件切换。 |
| 轨迹和统计 | [路线服务](src/services/route.service.ts)协调 GPX/FIT 导入、共享状态和备份。[共享模块](shared/)处理 FIT、统计、高程剖面及存储校验。纯模块可在 Node 测试运行。 |
| 地图显示 | [Mapbox/OSM](src/component/map-view.component.ts)共用 Mapbox GL JS；[高德宿主](src/component/amap-view.component.ts)通过固定消息把显示副本交给[隔离页](src/amap-frame/index.html)。地图渲染使用本地路线图层。 |
| 桌面运行时 | [主进程](main.js)管理窗口、IPC、凭据与保存队列，[preload](preload.js)公开固定能力，[存储模块](storage/store.mjs)持久化数据。[GPX Studio 窗口](desktop/gpx-studio.cjs)使用专用会话与一次性本机协议。 |

修改任一层前查阅 [AGENTS.md](AGENTS.md)。数据格式和兼容性以[路线统计](STATISTICS.md)、[保存与恢复机制](STORAGE.md)及其测试为准。

## 日常开发

1. 运行 `npm run dev`：启动 Angular 服务并等待就绪，再打开 Electron 开发窗口。
2. 修改 `src/` 会自动编译并刷新界面。修改 `main.js`、`preload.js`、`desktop/`、`storage/` 或 `shared/` 会重启 Electron，共享模块也参与前端编译。
3. 开发窗口使用 `%APPDATA%/veloroute-manager-development/`，与正式安装版的数据隔离；关闭窗口后在终端按 `Ctrl+C` 结束开发服务。
4. 每次变更由开发者先执行 `npm run check`，根据变更补充必要的测试，再说明用户应验证的界面行为。
5. 用户在开发窗口操作确认，无需打包、下载或重新安装。修改依赖、Angular 配置或启动脚本后应重新启动开发命令。

仅预览浏览器时使用 `npm start`，访问 <http://127.0.0.1:4200>；该模式的数据使用独立的浏览器 localStorage，不能替代桌面持久化验证。

## 检查与交付

首次运行 Playwright 时执行 `npx playwright install chromium --no-shell`。

| 命令 | 用途 |
| --- | --- |
| `npm run build` | 构建前端；相对资源路径适用于 Electron 的 `file://` 加载。 |
| `npm run test:storage` | 存储校验、迁移、原子写入、备份保护及故障恢复测试。 |
| `npm run test:statistics` / `npm run test:fit` | 轨迹统计、剖面插值以及 FIT 校验与码表样例。 |
| `npm test` | 统计、FIT、存储、生产构建与浏览器/Electron 测试。 |
| `npm run check` | 主进程语法检查、生产前端构建和自动化测试。 |
| `npm run electron:preview` | 构建后直接运行本地静态产物，验证与开发服务器的加载差异。 |
| `npm run electron:build` | 生成 `release/` 中的 Windows x64 NSIS 安装包。 |

- 打包前关闭静态预览窗口，避免构建产物被占用。发布前验证安装、启动、资源加载和卸载；日常界面改动无需安装包测试。
- 自动测试使用系统临时目录，结束后清理，不访问正式用户数据。在线底图依赖各自服务的有效凭据；高德测试替身只替换远程 SDK，隔离页及路线同步走产品代码。

## 提交与贡献

以 `main` 为主线，按改动创建短分支。一个 PR 尽量只解决一类问题。提交标题使用简短的中文行动语句，可选 `fix:`、`feat:`、`docs:` 等前缀。正文说明动机、兼容性及验证，发行说明从用户可见变更维护在更新日志中。

涉及统计、导入或存储时，注明统计口径、旧数据兼容或迁移影响。涉及地图或在线编辑器时，注明测试经过真实服务还是替身。需要样本时请优先使用生成的短轨迹，避免提交用户备份、账户凭据、设备标识和可识别的地点。公开讨论聚焦问题与可验证的证据，尊重参与者，漏洞请走[安全政策](SECURITY.md)。
- 保存状态、正常退出等待与备份恢复流程见 [STORAGE.md](STORAGE.md)。不要使用强制终止进程替代正常关闭的验收。
- 未保存修改可能阻止桌面刷新；待显示“已保存”后再刷新。主进程的开发热重启属于进程重启，不具备正常关闭握手的保证。
- 旧框架及打包工具的依赖审计仍包含已知漏洞，恢复构建不代表完成安全升级。运行 `npm audit` 查看详情；涉及 Angular/Electron 大版本的修复应另行评估，不直接执行 `npm audit fix --force`。
- Windows 重装依赖前关闭开发窗口；若编辑器占用 `node_modules/` 文件导致 `EBUSY`，先解除文件占用再运行 `npm ci`。不要关闭未保存的编辑文档或删除项目源码。
