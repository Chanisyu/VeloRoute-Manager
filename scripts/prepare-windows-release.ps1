<#
.SYNOPSIS
核对 Windows x64 安装包及版本，为 CI 或手动发行生成安装包与 SHA-256 清单。
.NOTES
从脚本位置定位仓库。本地及分支构建接受开发版本；tag 构建仅接受正式版、beta 或 rc，且必须与应用版本完全一致。
#>
$ErrorActionPreference = 'Stop'
$projectDir = Split-Path -Parent $PSScriptRoot
$manifest = Get-Content -LiteralPath (Join-Path $projectDir 'package.json') -Raw -Encoding utf8 | ConvertFrom-Json
$lock = Get-Content -LiteralPath (Join-Path $projectDir 'package-lock.json') -Raw -Encoding utf8 | ConvertFrom-Json -AsHashtable
$version = $manifest.version
$number = '(?:0|[1-9][0-9]*)'
$corePattern = "$number\.$number\.$number"
$releasePattern = "$corePattern(?:-(?:beta|rc)\.[1-9][0-9]*)?"
if ($version -cnotmatch "\A$releasePattern\z" -and $version -cnotmatch "\A$corePattern-dev\.$number\z") {
    throw "应用版本格式不受支持：$version"
}
if ($version -cne $lock.version -or $version -cne $lock.packages[''].version) {
    throw 'package.json 和 package-lock.json 的应用版本不一致。'
}
if ($env:GITHUB_REF_TYPE -eq 'tag' -and ($env:GITHUB_REF_NAME -cnotmatch "\Av$releasePattern\z" -or $env:GITHUB_REF_NAME -cne "v$version")) {
    throw "发行标签 $env:GITHUB_REF_NAME 必须与应用版本 v$version 完全一致，并符合发行版本格式。"
}

$releaseDir = Join-Path $projectDir 'release'
$installerName = "VeloRoute-Manager-$version-windows-x64-setup.exe"
$installer = Get-Item -LiteralPath (Join-Path $releaseDir $installerName)
$application = Get-Item -LiteralPath (Join-Path $releaseDir 'win-unpacked/VeloRoute Manager.exe')
$packageVersion = ($version -split '-')[0]
foreach ($binary in @($installer, $application)) {
    # electron-builder 将预发行后缀写入 FileVersion 文本；PE 固定数字字段仍用于 Windows 版本比较。
    $info = $binary.VersionInfo
    $numericVersion = "$($info.FileMajorPart).$($info.FileMinorPart).$($info.FileBuildPart)"
    if ($binary.Length -le 0 -or $info.FileVersion -cne $version -or $numericVersion -cne $packageVersion) {
        throw "$($binary.Name) 的 Windows 文件版本与 $version 不一致。"
    }
}

# NSIS 引导程序可为 32 位，因此核对解包应用 PE 头中的 x64 Machine 字段。
$reader = [IO.BinaryReader]::new($application.OpenRead())
try {
    if ($reader.ReadUInt16() -ne 0x5a4d) { throw '应用文件缺少有效的 DOS 头。' }
    $reader.BaseStream.Position = 0x3c
    $reader.BaseStream.Position = $reader.ReadUInt32()
    if ($reader.ReadUInt32() -ne 0x4550 -or $reader.ReadUInt16() -ne 0x8664) {
        throw '解包应用不是 Windows x64 PE 文件。'
    }
} finally {
    $reader.Dispose()
}

$hash = (Get-FileHash -LiteralPath $installer.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
$deliveryDir = Join-Path $releaseDir 'delivery'
$null = New-Item -ItemType Directory -Path $deliveryDir -Force
# CI 仅上传本次校验的两个精确路径，避免误传以前构建的版本。
$deliveryInstaller = Join-Path $deliveryDir $installerName
$checksum = Join-Path $deliveryDir "$installerName.sha256"
Copy-Item -LiteralPath $installer.FullName -Destination $deliveryInstaller
Set-Content -LiteralPath $checksum -Value "$hash  $installerName" -Encoding ascii
if ($env:GITHUB_OUTPUT) {
    "installer=$deliveryInstaller", "checksum=$checksum" | Add-Content -LiteralPath $env:GITHUB_OUTPUT -Encoding utf8
}
Write-Host "SHA-256 $hash  $installerName"
