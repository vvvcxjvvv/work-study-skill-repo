#!/bin/bash
# =============================================================================
# new-skill.sh — Create a new skill from template (agentskills.io compatible)
# Usage: bash scripts/new-skill.sh <skill-name>
# =============================================================================

set -euo pipefail

RED='\033[0;31m'; GREEN='\033[0;32m'; CYAN='\033[0;36m'; NC='\033[0m'
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

if [ $# -eq 0 ]; then
    echo -e "${RED}Error:${NC} Usage: bash scripts/new-skill.sh <skill-name>"
    echo "  Example: bash scripts/new-skill.sh deep-research"
    exit 1
fi

SKILL_NAME="$1"

# Validate kebab-case (agentskills.io standard: lowercase, digits, hyphens)
if ! echo "$SKILL_NAME" | grep -qE '^[a-z][a-z0-9]*(-[a-z0-9]+)*$'; then
    echo -e "${RED}Error:${NC} Name must be kebab-case (lowercase, digits, hyphens)"
    echo "  Valid: deep-research, code-review, pdf-gen"
    echo "  Invalid: DeepResearch, code_review, -bad, bad--bad"
    exit 1
fi

SKILL_DIR="$REPO_ROOT/skills/$SKILL_NAME"

if [ -d "$SKILL_DIR" ]; then
    echo -e "${RED}Error:${NC} Skill already exists: $SKILL_DIR"
    exit 1
fi

TODAY=$(date +%Y-%m-%d)

echo -e "${CYAN}Creating skill: ${GREEN}$SKILL_NAME${NC}"

# Create directories
mkdir -p "$SKILL_DIR/examples"
mkdir -p "$SKILL_DIR/references"

# Generate SKILL.md (agentskills.io standard format)
cat > "$SKILL_DIR/SKILL.md" << EOF
---
name: ${SKILL_NAME}
description: TODO: 一句话描述功能及使用场景。描述中的关键词用于 Agent 自动匹配触发。
license: MIT
compatibility: Designed for Claude Code, Codex, WorkBuddy, Cursor, Gemini CLI
metadata:
  version: "1.0.0"
  status: draft
  category: ""
  tags: ""
---

# ${SKILL_NAME}

## Overview

TODO: 2-3 句话说明这个技能做什么、什么场景下用。

---

## Iron Rules

> **IRON RULE 1**: TODO

---

## Anti-Patterns

| 错误做法 | 为什么失败 | 正确做法 |
|----------|-----------|---------|
| TODO | TODO | TODO |

---

## Workflow

### Stage 1: TODO

- **Input**: TODO
- **Actions**:
  1. TODO
- **Output**: TODO

---

## Examples

\`\`\`
TODO: 示例
\`\`\`

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | ${TODAY} | Initial draft |
EOF

echo "  ✓ $SKILL_DIR/SKILL.md"
echo "  ✓ $SKILL_DIR/examples/"
echo "  ✓ $SKILL_DIR/references/"
echo ""
echo -e "${GREEN}Done!${NC} Edit $SKILL_DIR/SKILL.md to fill in the TODOs."
