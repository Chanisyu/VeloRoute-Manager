# 安全政策

## 报告漏洞

请通过仓库 Security → Advisories → Report a vulnerability 私下提交。该入口取决于维护者是否启用了 GitHub 的私密报告功能。如果入口暂不可用，可在公共 Issue 中仅请求私下联系，省略漏洞细节、轨迹、备份和凭据。[安全报告入口](https://github.com/Chanisyu/VeloRoute-Manager/security/advisories/new)

私密报告中请注明受影响的应用版本或提交、Windows 版本、预期影响和最小可复现条件。优先使用合成轨迹和测试账户。修复或缓解方案以 GitHub 安全公告、更新日志和发行说明为准。

## 维护范围

当前源码以 `main` 为维护入口，安全修复随正式发行提供。地图服务自身的账户、可用性和计费问题应联系对应提供方。[数据与第三方服务](documentation/DATA-AND-SERVICES.md)

## 桌面安全设计

- 主窗口加载本地构建或固定的回环开发地址，启用上下文隔离与沙盒，关闭 Node 集成。preload 仅桥接固定能力，主进程校验顶层页面及发送者，保存前再次校验完整快照。
- 主窗口阻止页面导航和新建窗口，支持的地图官网链接交给系统浏览器。默认会话拒绝网页权限请求。高德在无同源权限的 iframe 运行，宿主只接收来自该框架的预期消息。
- GPX Studio 使用独立会话和无 preload 的沙盒窗口。导航限于官网，只有官方顶层编辑页可在用户确认后访问定位。GPX 副本通过专用的一次性地址读取。

Electron 30 已结束上游支持。应优先在独立变更中升级 Electron 和打包工具，确保 GPX Studio 定位与协议、沙盒、地图及 Windows 安装路径通过回归。Angular 与 TypeScript 的依赖升级独立验证。主窗口当前使用 `file://` 加载，生产 CSP 与自定义应用协议迁移应结合 Angular 构建、Mapbox worker、内联样式和高德资源验证。[Electron 30 支持状态](https://releases.electronjs.org/release/v30.5.1) · [Electron 安全指南](https://www.electronjs.org/docs/latest/tutorial/security/)
