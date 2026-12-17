$script:Versions = @()
# 验证本仓库所有 skills 的规范性
# 用法: .\validate.ps1
# 退出码 0 = 通过, 1 = 有错误

$ErrorCount = 0
$SkillRoot = Join-Path $PSScriptRoot "skills"

function Fail($msg) {
    Write-Host "  FAIL: $msg" -ForegroundColor Red
    $script:ErrorCount++
}
function Pass($msg) {
    Write-Host "  OK: $msg" -ForegroundColor Green
}

Write-Host "=== Skills 验证 ==="

$skillDirs = Get-ChildItem $SkillRoot -Directory
$allTriggers = @{}  # trigger phrase -> skill name

foreach ($dir in $skillDirs) {
    $skillMd = Join-Path $dir.FullName "SKILL.md"
    Write-Host "`n[$($dir.Name)]"

    # 1. SKILL.md 存在
    if (-not (Test-Path $skillMd)) { Fail "SKILL.md 不存在"; continue }
    Pass "SKILL.md 存在"

    $raw = Get-Content $skillMd -Raw -Encoding UTF8

    # 2. frontmatter 存在
    if ($raw -notmatch '(?s)^---\s*\n(.+?)\n---\s*\n') { Fail "YAML frontmatter 缺失或格式错误"; continue }
    $frontmatter = $Matches[1]
    Pass "frontmatter 存在"

    # 3. name 字段与目录名一致
    if ($frontmatter -notmatch 'name:\s*(\S+)') { Fail "frontmatter 缺少 name 字段" }
    else {
        $name = $Matches[1]
        if ($name -eq $dir.Name) { Pass "name '$name' 与目录一致" }
        else { Fail "name '$name' 与目录名 '$($dir.Name)' 不一致" }
    }

    # 4. name 格式（小写字母数字连字符，最长 64）
    if ($name -notmatch '^[a-z0-9][a-z0-9-]{0,63}$') { Fail "name '$name' 不符合格式（小写字母/数字/连字符，最长 64）" }
    else { Pass "name 格式合法" }

    # 5. description 以 "Use when" 开头，不超过 1024 字符
    if ($frontmatter -notmatch 'description:\s*"?(.+?)"?\s*$') { Fail "frontmatter 缺少 description" }
    else {
        $desc = $Matches[1]
        if ($desc -match '^Use when') { Pass "description 以 'Use when' 开头" }
        else { Fail "description 未以 'Use when' 开头" }
        if ($desc.Length -le 1024) { Pass "description 长度 $($desc.Length) <= 1024" }
        else { Fail "description 长度 $($desc.Length) > 1024" }
        # 提取触发词做冲突检测
        $triggers = [regex]::Matches($desc, '[\u4e00-\u9fff][\u4e00-\u9fff，、\s]{0,15}[\u4e00-\u9fff]') | ForEach-Object { $_.Value.Trim() }
        foreach ($t in $triggers) {
            if ($t.Length -ge 2) {
                if ($allTriggers.ContainsKey($t) -and $allTriggers[$t] -ne $dir.Name) {
                    Fail "触发词冲突: '$t' 同时出现在 '$($allTriggers[$t])' 和 '$($dir.Name)'"
                } else {
                    $allTriggers[$t] = $dir.Name
                }
            }
        }
    }

    # 6. 行数 <= 100（超过建议拆 references，仅提示）
    $lineCount = (Get-Content $skillMd -Encoding UTF8).Count
    if ($lineCount -le 100) { Pass "行数 $lineCount <= 100" }
    else { Write-Host "  WARN: 行数 $lineCount > 100，考虑拆分到 references/" -ForegroundColor Yellow }

    # 7. 引用其他 skill 时不使用仓库内相对路径
    $crossRefs = [regex]::Matches($raw, 'skills/[a-z-]+/') | ForEach-Object { $_.Value }
    if ($crossRefs.Count -gt 0) { Fail "发现仓库内相对路径引用: $($crossRefs -join ', ')" }
    else { Pass "无仓库内相对路径引用" }

    # 8. 无硬编码 GitHub 用户名/仓库地址
    if ($raw -match 'ainiu13') { Fail "发现硬编码仓库地址 (ainiu13)" }
    else { Pass "无硬编码仓库地址" }
}

# 9. plugin 清单 JSON 合法性
Write-Host "`n[plugin 清单]"
foreach ($j in @('.claude-plugin\plugin.json', '.claude-plugin\marketplace.json', '.codex-plugin\plugin.json')) {
    $path = Join-Path $PSScriptRoot $j
    try {
        $json = Get-Content $path -Raw | ConvertFrom-Json
        Pass "$j JSON 合法"
        # 一致性：版本号统一
        if ($json.version) { $script:Versions += "$($json.version)" }
        elseif ($json.plugins -and $json.plugins[0].version) { $script:Versions += "$($json.plugins[0].version)" }
        else { $script:Versions += "missing" }
    } catch {
        Fail "$j JSON 解析失败: $_"
    }
}
$distinctVersions = $script:Versions | Select-Object -Unique
if ($distinctVersions.Count -gt 1) { Fail "plugin 清单版本号不一致: $($script:Versions -join ', ')" }
else { Pass "版本号一致" }

Write-Host "`n=== 结果 ==="
if ($ErrorCount -eq 0) {
    Write-Host "全部通过 ✓" -ForegroundColor Green
    exit 0
} else {
    Write-Host "$ErrorCount 个错误" -ForegroundColor Red
    exit 1
}
