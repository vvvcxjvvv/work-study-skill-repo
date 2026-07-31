# Changelog

## [2.5.0] - 2026-07-31

### Changed
- `tech-radar` 升级至 v1.1.0：
  - Stage 2 新增独立必输出模块 8「全链路异常与降级容灾分析」
  - Iron Rule 3 补充：熔断、降级、故障传播流程必须配套文字 + 注释伪代码 + ASCII 状态流转图
  - 方案对比新增第 7 维度「异常防护、降级策略、故障隔离能力」横向对比
  - 新增容灾手段统一分析模板

## [2.4.0] - 2026-06-13

### Added
- 新增 `book-insight` 技能（原 `book-reading`）：通用书籍精读与洞见提取（五类书籍类型自适应问题集、三维批判性评估、Markdown 读书报告输出模板、多本书横向对比）

## [2.3.0] - 2026-06-09

### Added
- 新增 `paper-reading` 技能：科研论文精读与拆解（论文类型自适应问题集、批判性阅读四维 checklist、多篇对比场景、论文获取指引）

## [2.2.0] - 2026-05-31

### Added
- 新增 `tech-radar` 技能：技术代码解析与方案选型分析（两阶段流程、7 模块分析、6 维度对比）

## [2.1.0] - 2026-05-30

### Changed
- **SKILL.md 格式对齐 agentskills.io 开放标准**：`version`/`status`/`category`/`tags`/`triggers` 移入 `metadata` 子字段
- 新增 `compatibility` 字段，声明跨工具兼容性
- `description` 现在包含触发关键词，用于 Agent 自动匹配发现

### Added
- `scripts/setup.sh` — 一键将技能集成到 Codex / WorkBuddy
- AGENTS.md 补充渐进式加载和集成说明

### Removed
- 非标准顶层 frontmatter 字段（`version`/`status`/`category`/`tags`/`triggers`/`related_skills`）

## [2.0.0] - 2026-05-30

### Changed
- 大幅精简：从过度工程化改为极简通用设计
- CLAUDE.md → AGENTS.md（跨工具通用）
- 删除工具特定配置、过度文档、共享资源目录

## [1.0.0] - 2026-05-30

### Added
- 初始仓库骨架和 hello-world 演示技能
