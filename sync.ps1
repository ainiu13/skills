# 将 skills/ 下的所有 skill 同步到本机 AI 助手的 skills 安装目录
# 用法: .\sync.ps1 [-Target <目标目录>]
# 不指定 Target 时按优先级自动探测: ~/.agents/skills → ~/.codex/skills

param(
    [string]$Target = ""
)

$Source = Join-Path $PSScriptRoot "skills"

if (-not $Target) {
    $candidates = @(
        (Join-Path $env:USERPROFILE ".agents\skills"),
        (Join-Path $env:USERPROFILE ".codex\skills")
    )
    foreach ($c in $candidates) {
        if (Test-Path $c) { $Target = $c; break }
    }
    if (-not $Target) {
        Write-Host "未找到已存在的 skills 安装目录。请指定: .\sync.ps1 -Target <路径>" -ForegroundColor Yellow
        exit 1
    }
}

Write-Host "同步 $Source → $Target"
Get-ChildItem $Source -Directory | ForEach-Object {
    $dest = Join-Path $Target $_.Name
    if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
    Copy-Item $_.FullName $dest -Recurse -Force
    Write-Host "  $($_.Name) ✓"
}
Write-Host "完成。"
