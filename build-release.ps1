# 从本仓库 + 本机官方 OFM 安装的 Node 运行时，生成造物台插件 zip。
# 用法：powershell -ExecutionPolicy Bypass -File .\build-release.ps1 [-OfmDir "$env:LOCALAPPDATA\Our Free Model"]
param(
  [string]$OfmDir = (Join-Path $env:LOCALAPPDATA 'Our Free Model'),
  [string]$Version = '1.0.0',
  [string]$Out = ''
)
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$node = Join-Path $OfmDir 'runtime\node.exe'
if (-not (Test-Path -LiteralPath $node)) { throw "找不到 OFM 的 Node 运行时：$node" }
$stage = Join-Path $here '.release-stage'
if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
$runtime = Join-Path $stage 'runtime'
New-Item -ItemType Directory -Path $runtime -Force | Out-Null
Copy-Item -LiteralPath $node -Destination (Join-Path $runtime 'node.exe')
Copy-Item -LiteralPath (Join-Path $OfmDir 'runtime\LICENSE') -Destination (Join-Path $runtime 'LICENSE')
Copy-Item -LiteralPath (Join-Path $OfmDir 'runtime\version.json') -Destination (Join-Path $runtime 'version.json')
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
