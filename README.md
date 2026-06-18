# 共享技能中心 (Shared Skill Center)

让多个 Agent 框架（Hermes、Codex CLI、Claude Code、Cursor、Copilot、OpenClaw）共享同一份 SKILL.md，装一次技能，随处可用。

## 原理

通过 Windows **目录联接（Junction）** 让所有框架指向同一份 SKILL.md 文件，对框架完全透明。

## 快速开始

```bash
git clone https://github.com/<你的用户名>/shared-skill-center.git
cd shared-skill-center
bash setup.sh
```

## 使用

```bash
# 安装技能到所有框架
sync-skill <技能名> <URL或本地文件>

# 查看打通状态
sync-skill --list

# 修复断开的链接
sync-skill --repair
```

## 自定义框架

编辑 `scripts/sync-skill` 开头的 `FRAMEWORKS` 数组，添加或删除框架路径即可。
