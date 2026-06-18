---
name: shared-skill-center
description: 共享技能中心 — 通过 Windows Junction 让多个 Agent 框架（Hermes、Codex CLI、Claude Code、Cursor、Copilot、OpenClaw 等）共享同一份 SKILL.md，装一次处处可用。
version: 1.0.0
author: 李君陌
license: MIT
metadata:
  hermes:
    tags: [shared, junction, multi-agent, devops, setup]
    related_skills: [officecli]
---

# 共享技能中心 (Shared Skill Center)

让多个 Agent 框架共用同一份 SKILL.md，装一次技能，所有框架自动可见。

## 原理

```
.shared-skills/<技能名>/SKILL.md   ← 唯一的真实文件
    ↑ (目录联接 / Junction — 对框架完全透明)
    ├── Hermes   → AppData/Local/hermes/skills/<分类>/<技能名>/
    ├── Codex    → .agents/skills/<技能名>/
    ├── Claude   → .claude/skills/<技能名>/
    ├── Cursor   → .cursor/skills/<技能名>/
    ├── Copilot  → .copilot/skills/<技能名>/
    └── OpenClaw → .openclaw/skills/<技能名>/
```

Windows **目录联接（Junction）** 对框架完全透明，读写都穿透到同一份文件。

## 快速安装

```bash
git clone https://github.com/<你的用户名>/shared-skill-center.git
cd shared-skill-center
bash setup.sh
```

## 使用方式

### 安装新技能（一键打通所有框架）

```bash
sync-skill <技能名> <URL或本地文件>

# 例子：
sync-skill my-tool https://example.com/SKILL.md
sync-skill officecli https://officecli.ai/SKILL.md
```

### 查看已安装的技能及打通状态

```bash
sync-skill --list
```

输出示例：
```
📋 共享技能中心: ~/.shared-skills/

  📄 officecli
      ✅ hermes
      ✅ codex
      ✅ claude
      ✅ cursor
      ✅ copilot
      ✅ openclaw
```

### 新增框架时补打通

```bash
sync-skill --link <技能名>
```

### 修复断开的 Junction（例如迁移目录后）

```bash
sync-skill --repair
```

## 自定义框架

编辑 `sync-skill` 脚本开头的 `FRAMEWORKS` 数组，添加或删除框架路径：

```bash
FRAMEWORKS=(
  "$HOME/AppData/Local/hermes/skills"        # Hermes AppData
  "$HOME/.agents/skills"                      # Codex CLI
  "$HOME/.claude/skills"                      # Claude Code
  "$HOME/.cursor/skills"                      # Cursor IDE
  "$HOME/.copilot/skills"                     # GitHub Copilot
  "$HOME/.openclaw/skills"                    # OpenClaw
  # 自定义框架加到这：
  # "$HOME/.windsurf/skills"                 # Windsurf
)
```

### Hermes 分类映射

Hermes 的技能路径带分类（如 `productivity/officecli`），需要维护 `HERMES_CATEGORY` 字典：

```bash
declare -A HERMES_CATEGORY
HERMES_CATEGORY["officecli"]="productivity"
# 新增:
# HERMES_CATEGORY["my-tool"]="devops"
```

支持的分类：`autonomous-ai-agents`, `creative`, `data-science`, `devops`, `email`, `github`, `mcp`, `media`, `mlops`, `note-taking`, `productivity`, `research`, `software-development` 等。

## 迁移共享中心目录

如果想把 `.shared-skills/` 搬到别处（如 `E:\AI_software\.shared-skills`）：

1. 移动目录：`mv ~/.shared-skills /e/AI_software/.shared-skills`
2. 修改 `sync-skill` 脚本开头的 `SHARED_DIR`
3. 跑 `sync-skill --repair` 重建所有 Junction

## 文件结构

```
shared-skill-center/
├── SKILL.md              ← 本技能文档
├── setup.sh              ← 一键安装脚本
├── scripts/
│   └── sync-skill        ← 核心工具脚本
└── references/
    └── frameworks.md     ← 支持的框架及路径说明
```

## 卸载

```bash
# 清理所有 Junction（还原为独立副本）
sync-skill --unlink-all

# 删除共享中心
rm -rf ~/.shared-skills
rm -f ~/.local/bin/sync-skill
```

## 常见问题

**Q: Junction 和符号链接有什么区别？**  
Junction 是 Windows 原生的目录联接，对程序完全透明，不需要管理员权限即可创建。它只支持本地 NTFS 卷，不支持网络路径。

**Q: 修改一个框架里的技能文件，其他框架会同步吗？**  
会。所有框架都通过 Junction 指向同一份物理文件，修改一处所有框架立即可见。

**Q: 框架升级后会丢失 Junction 吗？**  
部分框架升级时可能会重建 skills 目录。升级后跑 `sync-skill --repair` 即可恢复。

## Verification Checklist

- [ ] `sync-skill --list` 能看到已安装的技能
- [ ] 每个技能在所有框架下都显示 ✅
- [ ] 修改 `.shared-skills/<技能名>/SKILL.md` 后，在任一框架加载该技能能看到修改内容
- [ ] `sync-skill <技能名> <URL>` 新装技能后，所有框架能立即识别
