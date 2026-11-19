# **VeloRoute Manager**

**VeloRoute Manager** 是基于 AI Studio 构建的桌面应用，用于组织、分析和查看 GPX、FIT 骑行路线。

## 总而言之就是你可以使用该软件方便、直观地查看、呈现、管理你的骑行路线。

<p align="center">
  <img src="./Screenshot/屏幕截图 2026-02-19 124401.png" width="100%" />
</p>

该应用基于 **Angular (v18+)** 和 **Electron** 构建，采用 **Zone.js** 架构以实现高性能渲染，并结合 **Mapbox GL JS** 提供令人惊叹的 3D 地形可视化体验。

## 主要功能

- **简体中文界面**：页面、地图控件、桌面菜单及提示使用中文；已有路线和文件夹名称保持原文。

### 高级地图可视化

* **3D 地形渲染**：基于 Mapbox GL JS v3，支持真实的 3D 地形（DEM）和大气雾效。
* **底图切换**：支持 Mapbox Outdoors、OpenStreetMap 和高德地图。三种底图均可叠加导入的路线。
* **动态视角**：支持地图倾斜（Pitch）和旋转，按住右键即可查看地形起伏。
* **对比模式 (Comparison Mode)**：一键切换视图模式，按文件夹颜色对路线进行着色，便于比较不同类型的路线集合。

### 路线分析与管理

- **批量导入**：在文件夹中混选 `.gpx` 和 `.fit`。FIT 支持包含定位点的活动或路线文件，提取轨迹与高程。路线列表在距离和累计爬升后显示 `GPX` 或 `FIT`。
- **路线数据**：导入后显示以下指标：
  * 总距离 (km)
  * 累计爬升 / 下降 (m)
  * 平均上坡坡度 / 最大坡度 (%)
- **统计口径**：GPX 按轨迹高程计算。FIT 直接读取码表的升降及坡度汇总，缺项显示 `-`。“最大坡度”一栏对应 GPX 的最大100米平均上坡坡度或 FIT 汇总的最大上坡坡度。详情见 [路线统计](STATISTICS.md)。
- **交互剖面图**：路线详情显示高程剖面，悬停查看里程、高程及20米平均坡度；支持滚轮横向缩放、左键拖动和恢复全程，缺失内容直接省略。
- **文件夹管理**：创建自定义文件夹（如 "To Ride", "Completed", "Hiking"）来分类路线。
- **路线编辑**：重命名路线、添加描述、在文件夹之间移动路线。

### 数据持久化

- **Local-First**：基于 Electron 的本地文件存储，数据保存在用户的本地系统中 (storage.json)，无需依赖云端数据库。储存路径：C:\Users\<你的用户名>\AppData\Roaming\veloroute-manager\storage.json
- **备份与恢复**：内置 JSON 格式的完整数据导出与导入功能，防止数据丢失。
- **可靠保存**：自动合并连续修改，显示保存状态；桌面使用原子替换和上一版备份，正常关闭前等待保存。损坏数据进入保护与恢复流程，兼容旧格式备份。具体保证和限制见 [保存与恢复机制](STORAGE.md)。

## 技术栈

本项目采用了最新的前端技术栈，确保代码的可维护性和高性能：

* **Core Framework**：Angular 18+（独立组件、信号、Zone.js 变更检测）。
* **Desktop Container**: [Electron](https://www.google.com/url?sa=E&q=https%3A%2F%2Fwww.electronjs.org%2F) (通过 IPC 通信处理本地文件读写)。
* **Styling**: [Tailwind CSS](https://www.google.com/url?sa=E&q=https%3A%2F%2Ftailwindcss.com%2F) (实用优先的 CSS 框架)。
* **Map Engine**: [Mapbox GL JS v3](https://www.google.com/url?sa=E&q=https%3A%2F%2Fdocs.mapbox.com%2Fmapbox-gl-js%2F) (需 API Key)。
* **Language**: TypeScript (ES2022)。

## 快速开始

请前往 [Releases 页面](https://github.com/chanisyu/VeloRoute-Manager/releases) 下载最新版本：
- **安装版:** 下载 `.exe` 直接安装。
- **便携版:** 下载 `.zip` 包，解压后运行 `.exe` 即可。

## 开始

**本软件仅支持window环境下运行。**

### 开发环境

使用 Node.js **22.22.3**、npm **10.9.8**（见 `.nvmrc`）。安装锁定依赖后，一条命令打开支持自动刷新的桌面开发窗口：

```bash
npm ci
npm run dev
```

修改前端源码自动刷新；修改 Electron 主进程或 preload 自动重启。开发与静态预览数据保存在 `%APPDATA%/veloroute-manager-development/`，不使用正式安装版的数据目录。

| 命令 | 用途 |
| --- | --- |
| `npm start` | 浏览器预览，地址为 http://127.0.0.1:4200 |
| `npm run check` | 语法检查、生产构建、浏览器与桌面冒烟测试 |
| `npm run electron:preview` | 构建后直接打开静态桌面产物 |
| `npm run electron:build` | 构建 Windows x64 NSIS 安装包，输出到 `release/` |

首次运行自动测试前执行 `npx playwright install chromium --no-shell`。详细流程、测试数据隔离和提交约定见 [开发与验证流程](DEVELOPMENT.md)。

## Mapbox 配置说明

使用 Outdoors (3D) 和 OpenStreetMap 需要 Mapbox Public Access Token。

1. 前往 [Mapbox.com](https://www.google.com/url?sa=E&q=https%3A%2F%2Fmapbox.com) 注册并获取免费的 Public Token。
2. 启动应用后，界面会提示输入 API Key。
   * *若跳过，后续可在设置中修改。*
3. 输入 Key 后，应用会自动验证并保存到本地设置中。

## 高德地图配置

1. 在[高德开放平台](https://lbs.amap.com/api/javascript-api-v2/prerequisites)申请 Web 端（JS API）Key 和安全密钥。
2. 在应用的**设置 → 地图设置**填入两项，点击**保存高德配置**。
3. 返回地图并选择**切换底图 → 高德地图**。仅配置高德凭据时，应用直接显示高德底图。

高德使用二维底图。叠加路线时在本地转换显示坐标，原始点与统计保存在路线数据中。桌面凭据独立加密存储，网页预览按标签页会话保存。

## GPX Studio 编辑

1. 在路线管理中，点击标题旁的 **GPX Studio** 打开官方编辑器，或选择路线后点击 **在 GPX Studio 编辑副本**。网页预览可先 **导出 GPX**，再在官方编辑器中打开文件。
2. 在 GPX Studio 完成编辑后，用其**导出**功能将结果保存为 GPX。
3. 回到路线详情点击 **导入编辑结果**，或通过目标文件夹的导入入口添加该文件。结果作为新路线保存。

桌面版通过独立的浏览器窗口加载官方编辑器，并在本机交接路线副本。使用官方编辑器无需配置 GPX Studio API Key。编辑器启动、在线底图、自动算路和补取高程依赖相应的在线服务，打开本地文件、剪裁及合并由编辑器在本机执行。GPX Studio 使用自己的底图配置，VeloRoute 的高德凭据不传给编辑器。详见 [GPX Studio 文件操作](https://gpx.studio/help/menu/file)和[路线规划说明](https://gpx.studio/help/toolbar/routing)。

Windows 版支持 GPX Studio 的当前位置按钮。请在 Windows「隐私和安全性 → 位置」启用定位服务并允许桌面应用访问位置。编辑器首次请求时会询问是否授权，授权有效至该编辑窗口关闭。

## 项目结构

```code
src/
├── app.component.ts          # 根组件，处理视图路由（Map vs Manage vs Settings）
├── component/
│   ├── map-view.component.ts      # 地图视图核心逻辑（Mapbox 初始化、图层管理）
│   ├── management-view.component.ts # 侧边栏管理界面（文件夹、路线列表、详情页）
│   └── settings-view.component.ts   # 设置页面（API Key 管理）
├── services/
│   └── route.service.ts      # 核心服务：状态管理 (Signals)、GPX/FIT 导入、数据持久化
├── main.ts                   # Angular 启动入口 (Zone.js 配置)
└── ...
main.js                       # Electron 主进程
preload.js                    # Electron 预加载脚本 (Context Bridge)
```



## 许可证

项目许可证见 [LICENSE](LICENSE)。底图数据及署名遵循 Mapbox、OpenStreetMap 和高德地图各自的服务条款。
