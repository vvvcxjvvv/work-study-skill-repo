# AI Agent Skill Repository

遵循 [agentskills.io](https://agentskills.io) 开放标准的通用技能集合。同一份 `SKILL.md` 无需修改即可在 Claude Code、Codex、WorkBuddy、Cursor、Gemini CLI 等工具中使用。

---

## 目录结构

```
├── AGENTS.md                # 跨工具行为准则 + 集成说明
├── README.md                # 本文件
├── CHANGELOG.md
│
├── skills/                  # 所有技能（符合 agentskills.io 标准）
│   └── <name>/
│       ├── SKILL.md          # 必需：name + description + 指令
│       ├── examples/         # 可选
│       └── references/       # 可选
│
├── templates/
│   └── SKILL.template.md     # 标准模板
│
└── scripts/
    ├── new-skill.sh          # 创建新技能
    └── setup.sh              # 一键集成到各工具
```

---

## 快速开始

### 创建技能

```bash
bash scripts/new-skill.sh <skill-name>
```

### 集成到工具

```bash
# Codex → ~/.agents/skills/
bash scripts/setup.sh codex

# WorkBuddy → ~/.workbuddy/skills/
bash scripts/setup.sh workbuddy

# 全部
bash scripts/setup.sh all
```

### 手动集成

| 工具 | 技能目录 | 方式 |
|------|---------|------|
| Codex | `~/.agents/skills/` | 软链接或复制 |
| WorkBuddy | `~/.workbuddy/skills/` | 软链接或复制 |
| Claude Code | 项目目录 | 引用 AGENTS.md |
| Cursor | 项目目录 | `.cursorrules` 引用 |

---

## SKILL.md 格式

每个技能文件包含 YAML frontmatter + Markdown 指令：

```yaml
---
name: skill-name           # 必需，kebab-case，必须等于目录名
description: 功能描述       # 必需，Agent 用它匹配触发
license: MIT               # 可选
compatibility: ...         # 可选，环境要求
metadata:                  # 可选，扩展字段
  version: "1.0.0"
  status: active
---
```

Body 部分自由格式，推荐包含：Iron Rules、Anti-Patterns、分阶段 Workflow、Examples。

---

## 设计原则

| 原则 | 说明 |
|------|------|
| 开放标准 | 完全兼容 [agentskills.io](https://agentskills.io)，跨工具通用 |
| 渐进式加载 | 发现时只加载 name+description，激活时才加载完整指令 |
| 一个技能一件事 | 复杂任务组合多个技能 |
| Iron Rules 硬约束 | 不是建议，Agent 必须遵守 |
| Anti-Patterns 来自实践 | 每踩一个坑加一条 |

---

## 参考

- [agentskills.io 标准规范](https://agentskills.io/specification)
- [openai/skills 官方仓库](https://github.com/openai/skills)
- [obra/superpowers](https://github.com/obra/superpowers)
- [Imbad0202/academic-research-skills](https://github.com/Imbad0202/academic-research-skills)
- [multica-ai/andrej-karpathy-skills](https://github.com/multica-ai/andrej-karpathy-skills)

---

## License

MIT
