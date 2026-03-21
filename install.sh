#!/usr/bin/env bash
# Install Cursor Multi-Agent Toolkit into a project.
# Typical: copy this folder to your-repo/cursor-toolkit and run ./install.sh from there.
# Or: PROJECT_ROOT=/path/to/project ./install.sh  OR  ./install.sh --project-root /path/to/project
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  ./install.sh [--project-root DIR]

  PROJECT_ROOT=DIR ./install.sh   # explicit target (if both env and --project-root are set, env wins)

If neither is set, the project root defaults to the parent of this toolkit folder
(e.g. when this lives at myproject/cursor-toolkit/).

Guards:
  - Refuses to install into $HOME when that would be the default parent (standalone clone).
  - Unless you set PROJECT_ROOT or --project-root, requires .git at the resolved project root.
EOF
}

TOOLKIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-.}")" && pwd)"

# Preserve env before we parse args (--project-root can override env)
_ENV_PROJECT_ROOT="${PROJECT_ROOT:-}"
unset PROJECT_ROOT || true

PROJECT_ROOT_EXPLICIT=0
PROJECT_ROOT_FLAG=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --project-root)
      if [[ $# -lt 2 ]]; then
        echo "error: --project-root requires a path" >&2
        exit 1
      fi
      PROJECT_ROOT_FLAG="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "error: unknown argument: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

# Resolution order: env PROJECT_ROOT, then --project-root, then default parent
if [[ -n "$_ENV_PROJECT_ROOT" ]]; then
  PROJECT_ROOT="$(cd "$_ENV_PROJECT_ROOT" && pwd)"
  PROJECT_ROOT_EXPLICIT=1
elif [[ -n "$PROJECT_ROOT_FLAG" ]]; then
  PROJECT_ROOT="$(cd "$PROJECT_ROOT_FLAG" && pwd)"
  PROJECT_ROOT_EXPLICIT=1
else
  PROJECT_ROOT="$(cd "$(dirname "$TOOLKIT_DIR")" && pwd)"
fi

# --- Guards ---
if [[ "$PROJECT_ROOT" == "$TOOLKIT_DIR" ]]; then
  echo "error: PROJECT_ROOT equals this toolkit directory ($TOOLKIT_DIR)." >&2
  echo "  Run from a copy inside your project (e.g. myproject/cursor-toolkit/install.sh)," >&2
  echo "  or set an explicit target: ./install.sh --project-root /path/to/your/project" >&2
  exit 1
fi

if [[ "$PROJECT_ROOT_EXPLICIT" -eq 0 ]]; then
  if [[ "$PROJECT_ROOT" == "$HOME" ]]; then
    echo "error: default project root would be your home directory ($HOME)." >&2
    echo "  This usually means you ran ./install.sh from a standalone clone at ~/something." >&2
    echo "  Fix: ./install.sh --project-root /path/to/the/repo/you/want/to/install/into" >&2
    exit 1
  fi
  if [[ ! -d "$PROJECT_ROOT/.git" ]]; then
    echo "error: no .git at project root: $PROJECT_ROOT" >&2
    echo "  Pass an explicit project if this is intentional:" >&2
    echo "    ./install.sh --project-root \"$PROJECT_ROOT\"" >&2
    exit 1
  fi
fi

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

echo "Done. See README.md for usage; use --project-root when not using a nested cursor-toolkit/ layout."
