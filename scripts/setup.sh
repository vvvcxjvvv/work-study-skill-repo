#!/bin/bash
# =============================================================================
# setup.sh — Integrate skills with supported AI tools
# Usage: bash scripts/setup.sh [codex|workbuddy|all]
# =============================================================================

set -euo pipefail

RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; NC='\033[0m'
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILLS_SRC="$REPO_ROOT/skills"

echo -e "${CYAN}=== Skill Integration Setup ===${NC}"
echo ""

# Detect target
TARGET="${1:-all}"

setup_codex() {
    local DEST="$HOME/.agents/skills"
    echo -e "${YELLOW}[Codex]${NC} Destination: $DEST"
    mkdir -p "$DEST"

    for skill_dir in "$SKILLS_SRC"/*/; do
        local name=$(basename "$skill_dir")
        if [ -L "$DEST/$name" ]; then
            echo "  · $name (already linked)"
        elif [ -d "$DEST/$name" ]; then
            echo "  · $name (exists, skipping — remove manually to re-link)"
        else
            ln -s "$skill_dir" "$DEST/$name"
            echo "  ✓ $name → $DEST/$name"
        fi
    done
    echo ""
}

setup_workbuddy() {
    local DEST="$HOME/.workbuddy/skills"
    echo -e "${YELLOW}[WorkBuddy]${NC} Destination: $DEST"
    mkdir -p "$DEST"

    for skill_dir in "$SKILLS_SRC"/*/; do
        local name=$(basename "$skill_dir")
        if [ -L "$DEST/$name" ]; then
            echo "  · $name (already linked)"
        elif [ -d "$DEST/$name" ]; then
            echo "  · $name (exists, skipping — remove manually to re-link)"
        else
            ln -s "$skill_dir" "$DEST/$name"
            echo "  ✓ $name → $DEST/$name"
        fi
    done
    echo ""
}

case "$TARGET" in
    codex)
        setup_codex
        ;;
    workbuddy)
        setup_workbuddy
        ;;
    all)
        setup_codex
        setup_workbuddy
        ;;
    *)
        echo -e "${RED}Unknown target: $TARGET${NC}"
        echo "Usage: bash scripts/setup.sh [codex|workbuddy|all]"
        exit 1
        ;;
esac

echo -e "${GREEN}Done!${NC} Skills are now available in the target tool(s)."
echo ""
echo -e "${CYAN}Manual integration for other tools:${NC}"
echo "  Claude Code:   point CLAUDE.md to skills/ directory"
echo "  Cursor:        add skills/ to .cursorrules"
echo "  Gemini CLI:    place skills in gemini skills directory"
