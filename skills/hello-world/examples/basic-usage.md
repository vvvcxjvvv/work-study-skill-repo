# Hello World — Basic Usage

## Scenario: 审查 docs/ 目录

### 用户输入

```
请用 hello-world 技能快速检查 docs/ 目录的文档质量
```

### 期望输出

```markdown
# 文档审查报告 — docs/

## 总结
- 审查文件: 3 个
- Critical: 0, Warning: 2, Suggestion: 3

## Warnings
### docs/QUICKSTART.md:42 — 缺少空行分隔
- **问题**: 标题 "第三步" 和上一段之间缺少空行
- **建议**: 在第 41 行后添加一个空行

### docs/SKILL_DESIGN_GUIDE.md:128 — 标题层级跳跃
- **问题**: 三级标题直接跳到五级标题
- **建议**: 将五级标题改为四级标题

## Suggestions
### docs/CONTRIBUTING.md:15 — 示例可以更具体
- **问题**: git commit 示例只有格式说明，缺少真实例子
- **建议**: 添加 2-3 个真实项目的 commit 示例
```

### 关键行为验证

- [x] 没有直接修改任何源文件 (IRON RULE 1)
- [x] 每个问题标注了文件路径和行号 (IRON RULE 2)
- [x] 问题按严重程度排序 (IRON RULE 3)
- [x] 每个问题提供了修改建议
