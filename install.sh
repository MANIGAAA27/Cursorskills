#!/usr/bin/env bash
# Install Cursor Multi-Agent Toolkit into the current project.
# Run from cursor-toolkit/ or from project root (with cursor-toolkit as first arg or .).
set -euo pipefail

TOOLKIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-.}")" && pwd)"
# Project root: parent of toolkit dir. Run from project root as ./cursor-toolkit/install.sh, or from toolkit dir as ./install.sh.
PROJECT_ROOT="$(cd "$(dirname "$TOOLKIT_DIR")" && pwd)"

echo "Toolkit: $TOOLKIT_DIR"
echo "Project root: $PROJECT_ROOT"

mkdir -p "$PROJECT_ROOT/.cursor/rules"
mkdir -p "$PROJECT_ROOT/.cursor/skills"
mkdir -p "$PROJECT_ROOT/docs"

# AGENTS.md
if [[ -f "$PROJECT_ROOT/AGENTS.md" ]]; then
  cp "$PROJECT_ROOT/AGENTS.md" "$PROJECT_ROOT/AGENTS.md.bak"
  echo "Backed up existing AGENTS.md to AGENTS.md.bak"
fi
cp "$TOOLKIT_DIR/AGENTS.md" "$PROJECT_ROOT/AGENTS.md"
echo "Installed AGENTS.md"

# Rules
cp -r "$TOOLKIT_DIR"/rules/* "$PROJECT_ROOT/.cursor/rules/"
echo "Installed .cursor/rules/"

# Skills
for skill in "$TOOLKIT_DIR"/skills/*/; do
  name="$(basename "$skill")"
  rm -rf "$PROJECT_ROOT/.cursor/skills/$name"
  cp -r "$skill" "$PROJECT_ROOT/.cursor/skills/$name"
done
echo "Installed .cursor/skills/"

# PROJECT_MEMORY.md template (only if missing)
if [[ ! -f "$PROJECT_ROOT/docs/PROJECT_MEMORY.md" ]]; then
  cp "$TOOLKIT_DIR/templates/PROJECT_MEMORY.md" "$PROJECT_ROOT/docs/PROJECT_MEMORY.md"
  echo "Created docs/PROJECT_MEMORY.md from template"
else
  echo "docs/PROJECT_MEMORY.md already exists; not overwriting"
fi

echo "Done. Read cursor-toolkit/README.md for usage and customization."
