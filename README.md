# VeloRoute Manager

VeloRoute Manager 是一款本地优先的 Windows 骑行路线管理工具。把码表记录的 FIT 和事先规划的 GPX 放进同一个路线库，按文件夹整理，在地图上对照路线，并查看里程、爬升和高程剖面。

[下载与发行记录](https://github.com/Chanisyu/VeloRoute-Manager/releases) · [用户指南](documentation/USER-GUIDE.md) · [开发与贡献](DEVELOPMENT.md) · [English overview](README.en.md)

![路线管理界面，显示示例骑行的统计指标和交互式高程剖面](documentation/route-profile.png)

## 可以做什么

- **整理路线。** 批量导入 GPX 轨迹、GPX 路线及含定位点的 FIT 活动或路线。在文件夹之间移动路线，编辑名称和简介，单独切换地图显示。
- **读懂爬坡。** 查看水平距离、累计升降和上坡坡度。GPX 根据轨迹高程估算，FIT 的升降和坡度来自设备会话汇总。悬停剖面可读取里程、高程和可计算的 20 米平均坡度。[统计口径与验证](STATISTICS.md)
- **对照路线。** 按路线颜色或文件夹颜色叠加轨迹。支持 Mapbox Outdoors、OpenStreetMap 和高德地图。底图需联网并设置相应凭据。
- **保留自己的路线库。** 导入、统计和保存在本机完成。可导出或恢复 JSON 备份，也可导出 GPX 副本，或在独立窗口交给在线 GPX Studio 编辑后导回。[数据与第三方服务](documentation/DATA-AND-SERVICES.md)

## 开始使用

1. 前往 [GitHub Releases](https://github.com/Chanisyu/VeloRoute-Manager/releases)，下载 Windows x64 安装程序。文件名、完整性校验和安装说明见[下载指南](documentation/USER-GUIDE.md#下载与安装)。
2. 安装并启动。首次使用可以跳过底图配置，直接进入「路线管理与 GPX / FIT 导入」。
3. 展开一个文件夹并导入轨迹。需要地图时，在「设置 → 地图设置」配置 Mapbox Public Access Token 或高德 Web 端 JS API 凭据。[底图配置与排查](documentation/USER-GUIDE.md#底图配置)

## 文档

| 我想了解 | 入口 |
| --- | --- |
| 安装、导入、路线操作、备份与故障排查 | [用户指南](documentation/USER-GUIDE.md) |
| 坐标、凭据、本地数据与在线服务边界 | [数据与第三方服务](documentation/DATA-AND-SERVICES.md) |
| GPX/FIT 统计含义与存储故障保护 | [路线统计](STATISTICS.md) · [保存与恢复机制](STORAGE.md) |
| 开发、提交和测试 | [开发与贡献](DEVELOPMENT.md) |
| 版本历史、发行和漏洞报告 | [更新日志](CHANGELOG.md) · [发行手册](documentation/RELEASING.md) · [安全政策](SECURITY.md) |

项目源码按 [MIT 许可证](LICENSE)发布。地图内容、署名和在线服务适用各提供方的条款。
