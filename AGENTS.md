# AGENTS.md

本仓库是一个通用 AI Agent 技能集合，遵循 [agentskills.io](https://agentskills.io) 开放标准。同一份 `SKILL.md` 无需修改即可在 Claude Code、Codex、WorkBuddy、Cursor、Gemini CLI 等工具中使用。

## 全局行为准则

### 1. Think Before Acting
- 陈述假设，不猜测
- 有歧义时列出多种解释
- 困惑时请求澄清

### 2. Keep It Simple
- 不为单次使用创建抽象
- 不添加未被请求的功能

### 3. Respect Scope
- 只做被要求的事，不扩大范围
- 注意到无关问题时指出但不擅自修改
- 对自己造成的改动负责（清理自己引入的遗留问题）

### 4. Goal-Driven
- 把命令式任务转为可验证的目标
- 多步骤任务先列验证计划

### 5. Evidence First
- 读文件前不猜内容
- 看日志前不猜原因

---

## 技能加载

`skills/` 目录下的每个子目录是一个技能，遵循渐进式加载：

1. **发现** — Agent 启动时读取所有技能的 `name` 和 `description`
2. **激活** — 任务匹配 `description` 中的关键词时加载完整 `SKILL.md`
3. **执行** — 按需加载 `references/` 和 `examples/` 中的文件

加载技能后，SKILL.md 中的 Iron Rules 优先级高于本文件的通用规则。

---

## 集成到各工具

```bash
# 一键安装到 Codex
bash scripts/setup.sh codex

# 一键安装到 WorkBuddy
bash scripts/setup.sh workbuddy

# 全部安装
bash scripts/setup.sh all
```
