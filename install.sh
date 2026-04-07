#!/bin/bash
# Brand Intelligence Kit — 一键安装脚本
# 适用于 macOS / Linux / Windows Git Bash

set -e

CLAUDE_DIR="$HOME/.claude"
SKILLS_DIR="$CLAUDE_DIR/skills"
COMMANDS_DIR="$CLAUDE_DIR/commands"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "========================================="
echo "  Brand Intelligence Kit — 安装中..."
echo "========================================="
echo ""

# 检查 Claude Code 目录
if [ ! -d "$CLAUDE_DIR" ]; then
    echo "[!] 未检测到 ~/.claude 目录"
    echo "    请先安装 Claude Code: https://claude.ai/code"
    exit 1
fi

# 创建目录
mkdir -p "$SKILLS_DIR/brand-intel-init"
mkdir -p "$SKILLS_DIR/brand-intel"
mkdir -p "$COMMANDS_DIR"

# 复制 Skills
cp "$SCRIPT_DIR/skills/brand-intel-init/SKILL.md" "$SKILLS_DIR/brand-intel-init/SKILL.md"
cp "$SCRIPT_DIR/skills/brand-intel/SKILL.md" "$SKILLS_DIR/brand-intel/SKILL.md"
echo "[OK] Skills 已安装"

# 复制 Commands
cp "$SCRIPT_DIR/commands/brand-intel-init.md" "$COMMANDS_DIR/brand-intel-init.md"
cp "$SCRIPT_DIR/commands/brand-intel.md" "$COMMANDS_DIR/brand-intel.md"
echo "[OK] Commands 已安装"

echo ""
echo "========================================="
echo "  安装完成!"
echo "========================================="
echo ""
echo "已安装:"
echo "  /brand-intel-init  — 初始化品牌智能框架"
echo "  /brand-intel       — 执行持续用户洞察研究"
echo ""
echo "使用方法:"
echo "  1. 打开 Claude Code"
echo "  2. 输入 /brand-intel-init"
echo "  3. 按提示填写品牌信息"
echo "  4. 用 /brand-intel 开始研究"
echo ""
echo "需要 Sorftime MCP 才能使用完整的数据采集功能"
echo "========================================="
