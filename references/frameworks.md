# 支持的 Agent 框架及技能目录路径

以下框架已在 `sync-skill` 脚本中预置。如果你使用其他框架，参考路径格式添加。

## Hermes Agent

| 位置 | 路径 |
|------|------|
| 默认技能 | `~/.hermes/skills/` |
| Hermes GUI 内置 | `~/AppData/Local/hermes/skills/<分类>/` |
| 配置映射 | `hermes config list skills` |

路径带分类（如 `productivity/officecli`），需要在 `HERMES_CATEGORY` 字典中维护。

## Codex CLI

| 位置 | 路径 |
|------|------|
| 技能目录 | `~/.agents/skills/<技能名>/SKILL.md` |
| 查看 | `ls ~/.agents/skills/` |

## Claude Code

| 位置 | 路径 |
|------|------|
| 技能目录 | `~/.claude/skills/<技能名>/SKILL.md` |
| 查看 | `ls ~/.claude/skills/` |

## Cursor

| 位置 | 路径 |
|------|------|
| 技能目录 | `~/.cursor/skills/<技能名>/SKILL.md` |
| 查看 | Cursor Settings → General → Skills |

## GitHub Copilot

| 位置 | 路径 |
|------|------|
| 技能目录 | `~/.copilot/skills/<技能名>/SKILL.md` |
| 查看 | VS Code → Copilot 设置 |

## OpenClaw

| 位置 | 路径 |
|------|------|
| 技能目录 | `~/.openclaw/skills/<技能名>/SKILL.md` |
| 查看 | `ls ~/.openclaw/skills/` |

## Windsurf

| 位置 | 路径 |
|------|------|
| 技能目录 | `~/.windsurf/skills/<技能名>/SKILL.md` |
| 查看 | 设置 → AI → Skills |

## 添加新框架

在 `sync-skill` 脚本的 `FRAMEWORKS` 数组末尾添加路径：

```bash
FRAMEWORKS=(
  ...
  "$HOME/.新框架/skills"
)
```

要求：
- 目录结构为 `<路径>/<技能名>/SKILL.md`
- 路径是绝对路径，可包含 `$HOME` 变量
- 如果某些技能在某个框架的分类不同，在 `HERMES_CATEGORY` 中管理
