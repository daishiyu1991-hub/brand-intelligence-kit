# Brand Intelligence Kit — Windows PowerShell 安装脚本

$ErrorActionPreference = "Stop"

$ClaudeDir = "$env:USERPROFILE\.claude"
$SkillsDir = "$ClaudeDir\skills"
$CommandsDir = "$ClaudeDir\commands"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "  Brand Intelligence Kit — Installing..." -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# 检查 Claude Code 目录
if (-not (Test-Path $ClaudeDir)) {
    Write-Host "[!] ~/.claude not found" -ForegroundColor Red
    Write-Host "    Install Claude Code first: https://claude.ai/code"
    exit 1
}

# 创建目录
New-Item -ItemType Directory -Force -Path "$SkillsDir\brand-intel-init" | Out-Null
New-Item -ItemType Directory -Force -Path "$SkillsDir\brand-intel" | Out-Null
New-Item -ItemType Directory -Force -Path "$CommandsDir" | Out-Null

# 复制 Skills
Copy-Item "$ScriptDir\skills\brand-intel-init\SKILL.md" "$SkillsDir\brand-intel-init\SKILL.md" -Force
Copy-Item "$ScriptDir\skills\brand-intel\SKILL.md" "$SkillsDir\brand-intel\SKILL.md" -Force
Write-Host "[OK] Skills installed" -ForegroundColor Green

# 复制 Commands
Copy-Item "$ScriptDir\commands\brand-intel-init.md" "$CommandsDir\brand-intel-init.md" -Force
Copy-Item "$ScriptDir\commands\brand-intel.md" "$CommandsDir\brand-intel.md" -Force
Write-Host "[OK] Commands installed" -ForegroundColor Green

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "  Done!" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Installed:"
Write-Host "  /brand-intel-init  — Initialize brand intelligence framework"
Write-Host "  /brand-intel       — Run ongoing customer research"
Write-Host ""
Write-Host "Usage:"
Write-Host "  1. Open Claude Code"
Write-Host "  2. Type /brand-intel-init"
Write-Host "  3. Fill in your brand info"
Write-Host "  4. Run /brand-intel to start research"
Write-Host ""
Write-Host "Sorftime MCP required for full data collection"
Write-Host "========================================="
