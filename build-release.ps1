# 从本仓库 + 本机官方 OFM 安装的 Node 运行时 + 官方 Bun zip，生成造物台插件 zip。
# 用法：powershell -ExecutionPolicy Bypass -File .\build-release.ps1 [-OfmDir "$env:LOCALAPPDATA\Our Free Model"] [-BunZip "D:\...\bun-windows-x64.zip"]
param(
  [string]$OfmDir = (Join-Path $env:LOCALAPPDATA 'Our Free Model'),
  [string]$BunZip = '',
  [string]$Version = '1.0.0',
  [string]$Out = ''
)
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$node = Join-Path $OfmDir 'runtime\node.exe'
if (-not (Test-Path -LiteralPath $node)) { throw "找不到 OFM 的 Node 运行时：$node" }
if (-not $BunZip) { $BunZip = $env:OFM_BUN_ZIP }
if (-not $BunZip) { $BunZip = Join-Path $here 'bun-windows-x64.zip' }
if (-not (Test-Path -LiteralPath $BunZip)) { throw "找不到 Bun 官方 zip：$BunZip（下载 https://github.com/oven-sh/bun/releases/tag/bun-v1.4.5 的 bun-windows-x64.zip，或用 -BunZip 指定）" }
$stage = Join-Path $here '.release-stage'
if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
$runtime = Join-Path $stage 'runtime'
New-Item -ItemType Directory -Path $runtime -Force | Out-Null
Copy-Item -LiteralPath $node -Destination (Join-Path $runtime 'node.exe')
Copy-Item -LiteralPath (Join-Path $OfmDir 'runtime\LICENSE') -Destination (Join-Path $runtime 'LICENSE')
Copy-Item -LiteralPath (Join-Path $OfmDir 'runtime\version.json') -Destination (Join-Path $runtime 'version.json')
$bunTmp = Join-Path $stage '.bun-tmp'
Expand-Archive -LiteralPath $BunZip -DestinationPath $bunTmp -Force
$bunExe = Get-ChildItem -LiteralPath $bunTmp -Recurse -File -Filter 'bun.exe' | Select-Object -First 1
if (-not $bunExe) { throw "Bun zip 里没找到 bun.exe：$BunZip" }
Copy-Item -LiteralPath $bunExe.FullName -Destination (Join-Path $runtime 'bun.exe')
Remove-Item -LiteralPath $bunTmp -Recurse -Force
Copy-Item -LiteralPath (Join-Path $OfmDir 'service') -Destination (Join-Path $stage 'service') -Recurse
foreach ($name in @('plugin.json', 'README.md', 'LICENSE', 'THIRD_PARTY_NOTICES.md', 'UPSTREAM.md', 'licenses')) {
  Copy-Item -LiteralPath (Join-Path $here $name) -Destination (Join-Path $stage $name) -Recurse
}
if (-not $Out) { $Out = Join-Path $here ("zaowutai-plugin-ofm-$Version.zip") }
if (Test-Path -LiteralPath $Out) { Remove-Item -LiteralPath $Out -Force }
Compress-Archive -Path (Join-Path $stage '*') -DestinationPath $Out -CompressionLevel Optimal
Remove-Item -LiteralPath $stage -Recurse -Force
$h = (Get-FileHash -LiteralPath $Out -Algorithm SHA256).Hash.ToLower()
Write-Host "zip=$Out bytes=$((Get-Item -LiteralPath $Out).Length) sha256=$h"
