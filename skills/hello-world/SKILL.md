---
name: hello-world
description: 演示技能模板，展示标准 SKILL.md 写法。用于文档质量审查场景，帮助 Agent 按规范检查文档的格式、内容和结构完整性。触发词包括：演示技能、hello world、技能模板、文档审查、格式检查。
license: MIT
compatibility: Designed for Claude Code, Codex, WorkBuddy, Cursor, Gemini CLI
metadata:
  version: "1.0.0"
  status: active
  category: demo
  tags: "demo, template, documentation-review"
---

# hello-world

## Overview

演示性质的技能，模拟"文档审查器"场景。展示 SKILL.md 的标准写法：标准 frontmatter、Iron Rules、Anti-Patterns、分阶段 Workflow。适用场景：需要 Agent 按照固定规范检查文档质量时。

---

## Iron Rules

> **IRON RULE 1**: 禁止直接修改源文件。所有建议以审查报告形式输出。

> **IRON RULE 2**: 每条问题必须附带文件路径和行号。

> **IRON RULE 3**: 问题按严重程度排序：Critical > Warning > Suggestion。

---

## Anti-Patterns

| 错误做法 | 为什么失败 | 正确做法 |
|----------|-----------|---------|
| 直接编辑文档修复问题 | 用户可能不同意修改 | 输出审查报告，标注位置和修改建议 |
| 一次列出 20+ 个问题 | 信息过载 | 按严重程度分组，Critical 优先 |
| 说"某段有错"不给位置 | 用户找不到 | 引用具体行号或上下文 |

---

## Workflow

### Stage 1: 加载文档

- **Input**: 文件路径或目录
- **Actions**:
  1. 读取目标文件
  2. 确认文件数量和总行数
- **Output**: 待审查文件清单

### Stage 2: 执行审查

- **Input**: 已确认的文件清单
- **Actions**:
  1. 检查格式规范（标题层级、缩进、空行）
  2. 检查内容质量（拼写、术语一致性）
  3. 检查结构完整性（必需章节）
- **Output**: 问题列表

### Stage 3: 生成报告

- **Input**: 问题列表
- **Actions**:
  1. 按严重程度排序
  2. 每个问题标注：级别 / 位置 / 描述 / 建议
  3. 生成总结统计
- **Output**: Markdown 审查报告

---

## Examples

```
用户: "帮我审查 docs/ 目录"
→ Stage 1: 列出文件清单 → 用户确认
→ Stage 2: 发现 3 Critical, 5 Warning, 2 Suggestion
→ Stage 3: 输出审查报告
```

详见 [examples/basic-usage.md](./examples/basic-usage.md)

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2026-05-30 | Initial demo skill |
