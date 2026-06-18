#!/usr/bin/env bash
# setup.sh — 共享技能中心一键安装
set -e

echo "========================================="
echo "   共享技能中心 — 一键安装"
echo "========================================="
echo ""

SHARED_DIR="$HOME/.shared-skills"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# 1. 创建共享目录
mkdir -p "$SHARED_DIR"
echo "📁 共享中心: $SHARED_DIR"

# 2. 安装 sync-skill 脚本
cp "$SCRIPT_DIR/scripts/sync-skill" "$SHARED_DIR/sync-skill"
chmod +x "$SHARED_DIR/sync-skill"
echo "📜 sync-skill 脚本就绪"

# 3. 快捷入口（到 PATH）
mkdir -p "$HOME/bin"
if [ ! -f "$HOME/bin/sync-skill" ]; then
  ln -sf "$SHARED_DIR/sync-skill" "$HOME/bin/sync-skill"
  echo "🔗 快捷方式: ~/bin/sync-skill"
fi

# 确保 ~/bin 在 PATH 中
if ! echo "$PATH" | grep -q "$HOME/bin"; then
  echo 'export PATH="$PATH:$HOME/bin"' >> "$HOME/.bashrc"
  echo "✅ 已将 ~/bin 加入 PATH"
fi

# 4. 复制自带的 SKILL.md 到共享中心（如果 repo 里有的话）
if [ -f "$SCRIPT_DIR/SKILL.md" ]; then
  cp "$SCRIPT_DIR/SKILL.md" "$SHARED_DIR/shared-skill-center/SKILL.md" 2>/dev/null || true
fi

echo ""
echo "🎉 安装完成！重新打开终端即可使用 sync-skill 命令"
echo ""
echo "快速入门:"
echo "  sync-skill --list               # 查看状态"
echo "  sync-skill my-tool <URL>        # 安装技能到所有框架"
echo "========================================="
