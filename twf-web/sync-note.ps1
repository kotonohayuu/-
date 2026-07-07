$ErrorActionPreference = "Stop"

# 2026-07-07: twf-web を保管庫の外（ユーザーフォルダ直下）に出したため、
# 「親フォルダを探索する」方式から「元ノートの置き場を明示指定する」方式に変更。
$sourceDir = Join-Path $env:USERPROFILE "かろーんの保管庫"
$target = Join-Path $PSScriptRoot "note.md"

if (-not (Test-Path -LiteralPath $sourceDir)) {
  throw "Source directory not found: $sourceDir"
}

$source = Get-ChildItem -LiteralPath $sourceDir -File -Filter "The Walten Files*.md" |
  Where-Object { $_.Name -notlike "*BunnyFarm*" } |
  Sort-Object LastWriteTime -Descending |
  Select-Object -First 1

if (-not $source) {
  throw "Source note not found in: $sourceDir. Expected a file like 'The Walten Files*.md'."
}

Copy-Item -LiteralPath $source.FullName -Destination $target -Force
Write-Host "note.md updated from source: $($source.FullName)"
