$ErrorActionPreference = "Stop"
$source = "D:\Codex\workflow仓库"
$target = "C:\Users\13363\Documents\Obsidian Vault\workflow仓库"

New-Item -ItemType Directory -Force -Path $target | Out-Null
Get-ChildItem -LiteralPath $source -Force | ForEach-Object {
  Copy-Item -LiteralPath $_.FullName -Destination $target -Recurse -Force
}
Write-Host "已同步到 Obsidian vault: $target"
