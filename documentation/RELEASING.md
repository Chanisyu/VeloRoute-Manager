# Windows 发行手册

[项目首页](../README.md) · [开发与贡献](../DEVELOPMENT.md) · [更新日志](../CHANGELOG.md)

## 版本与兼容性

遵循 [Semantic Versioning](https://semver.org/lang/zh-CN/) 的主版本、次版本、修订号约定。兼容的新功能提高次版本，兼容的修复提高修订号，不兼容的公开数据格式、备份或用户工作流变更应提高主版本并写明迁移与回退方式。软件版本、存储 Schema 版本和算法版本各有自己的演进规律。

| 阶段 | 样式 | 交付方式 |
| --- | --- | --- |
| 开发 | `1.1.0-dev.0` | 作为本地和分支构建的可识别版本。 |
| 测试 | `1.1.0-beta.1` 或 `1.1.0-rc.1` | 标签加 `v`，发布时启用 GitHub 的 Pre-release 标记。 |
| 稳定 | `1.1.0` | 标签加 `v`，关闭 Pre-release 标记，完成整套试装和数据验证后发布。 |

`package.json` 是版本来源，`package-lock.json` 必须一致。Electron「帮助 → 关于 VeloRoute Manager」、Windows 文件版本文本和发行文件名使用完整构建版本。Windows PE 也保存一组仅包含主、次、修订号和第四位数字的数值版本。标签与已公开二进制发布后保持固定，出错时使用新版本修复。

## 发行步骤

1. 在 `main` 的常规变更中执行 `npm version <版本> --no-git-tag-version`，更新 [CHANGELOG.md](../CHANGELOG.md) 并保留下一轮未发行空间。核对更新说明、适用系统、第三方服务要求、兼容性、备份和已知问题。
2. 等待该提交的 Windows 验证成功，由维护者为同一提交创建并推送带注释的 `v<版本>` 标签。标签构建核对版本、运行全套测试、生成 Windows x64 安装程序及 SHA-256 清单。GitHub Actions 需要具备读取源码和上传工作流产物的常规权限。
3. 下载标签运行中名为 `windows-x64-<提交 SHA>` 的产物。解压后应有 `VeloRoute-Manager-<版本>-windows-x64-setup.exe` 及同名 `.exe.sha256`。附件哈希针对安装程序。Actions 下载外层 ZIP 是交付容器，用户发行页只附其中两个文件。
4. 在干净的 Windows x64 测试环境验证安装、启动与版本、GPX/FIT 导入、底图与 GPX Studio（用自己的测试凭据及低敏路线）、退出重启、旧版升级、备份恢复和卸载数据保留。分别记录实际试装系统及结果。涉及数据迁移时，从旧版本先导出独立备份，记录回退恢复路径。
5. 在 GitHub 上从现有标签创建 **Draft Release**，标题用 `VeloRoute Manager v<版本>`。添加核对过的安装程序及清单，按阶段设置 Pre-release，从下载链接重新检查资产名称和哈希。维护者审阅草稿后手动发布。

CI 产物当前使用未签名构建。SHA-256 用于检查下载和构建产物字节是否一致。Authenticode 代码签名用于验证发布者，SmartScreen 还会根据应用声誉等信号判断。引入签名时，应在签名后重新生成 SHA-256，在隔离环境验证签名、时间戳和安装，然后在发行说明记录签名主体。Actions 链接和提交 SHA 提供构建来源的追踪入口。

本机复核安装程序时使用 PowerShell 7（`pwsh`）和项目开发运行时。

```powershell
npm run check
$env:CSC_IDENTITY_AUTO_DISCOVERY = 'false'
npm run electron:build
./scripts/prepare-windows-release.ps1
```

本地生成的两个交付文件位于 `release/delivery/`。构建目录的 `win-unpacked`、调试文件和构建器中间产物供验证使用。当前正式交付目标为 Windows x64 安装程序。

## 发行说明模板

```markdown
## 本版变化

- 写出用户能观察到的新功能、改进、修复或安全变更。

## 下载与安装

- Windows x64 安装程序：填入附件文件名。
- 已验证系统：填入实际试装的 Windows 版本。
- SHA-256：填入清单附件名。签名：填入状态或有效签名主体。
- 构建来源：填入标签对应的 GitHub Actions 链接和提交 SHA。

## 升级与数据

- 填入可升级来源、备份步骤、兼容性变化和回退方式。

## 已知问题

- 列出会影响使用的已知问题、影响范围及可行解决办法。
```
