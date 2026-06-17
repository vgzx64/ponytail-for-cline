#!/usr/bin/env bash
# install.sh — Install ponytail for Cline
#
# Usage:
#   ./install.sh              # Interactive — choose skill or rules, workspace or global
#   ./install.sh --skill      # Install as Cline skill (recommended)
#   ./install.sh --rules      # Install as Cline rules (always-on)
#   ./install.sh --global     # Install globally (all projects)
#   ./install.sh --help       # Show this help
#
# Examples:
#   ./install.sh --skill           # Install skill in current project
#   ./install.sh --skill --global  # Install skill globally
#   ./install.sh --rules           # Install rules in current project

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PONYTAIL_SKILL_SRC="$SCRIPT_DIR/.cline/skills/ponytail/SKILL.md"
PONYTAIL_RULES_SRC="$SCRIPT_DIR/.clinerules/ponytail.md"

# ── Platform detection ───────────────────────────────────────────────────
detect_global_dir() {
  case "$(uname -s)" in
    Linux)   echo "$HOME/.cline" ;;
    Darwin)  echo "$HOME/.cline" ;;
    CYGWIN*|MINGW*|MSYS*) echo "$USERPROFILE/.cline" ;;
    *)       echo "$HOME/.cline" ;;
  esac
}

# ── Resolve symlink to real file ────────────────────────────────────────
resolve_source() {
  local src="$1"
  if command -v realpath &>/dev/null; then
    realpath "$src"
  elif readlink -f "$src" &>/dev/null; then
    readlink -f "$src"
  else
    # fallback: use cp -L which follows symlinks
    echo "$src"
  fi
}

# ── Parse flags ──────────────────────────────────────────────────────────
MODE=""
GLOBAL=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --skill) MODE="skill" ; shift ;;
    --rules) MODE="rules" ; shift ;;
    --global) GLOBAL=true ; shift ;;
    --help|-h)
      sed -n '/^#/p; /^$/q' "$0" | sed 's/^#//'
      exit 0
      ;;
    *) echo "Unknown option: $1"; exit 1 ;;
  esac
done

# ── Choose mode if not specified ─────────────────────────────────────────
if [[ -z "$MODE" ]]; then
  echo "Install ponytail for Cline"
  echo "=========================="
  echo "1) As a Skill (on-demand — recommended)"
  echo "2) As Rules (always-on)"
  read -rp "Choice [1/2]: " choice
  case "$choice" in
    2) MODE="rules" ;;
    *) MODE="skill" ;;
  esac

  if [[ "$GLOBAL" == false ]]; then
    read -rp "Install globally (all projects)? [y/N]: " global_choice
    [[ "$global_choice" =~ ^[yY] ]] && GLOBAL=true
  fi
fi

# ── Determine target directory ──────────────────────────────────────────
SKILL_RESOLVED="$(resolve_source "$PONYTAIL_SKILL_SRC")"
RULES_RESOLVED="$(resolve_source "$PONYTAIL_RULES_SRC")"

if [[ "$GLOBAL" == true ]]; then
  GLOBAL_DIR="$(detect_global_dir)"
  case "$MODE" in
    skill)
      TARGET="$GLOBAL_DIR/skills/ponytail/SKILL.md"
      echo "→ Installing skill globally at $TARGET"
      mkdir -p "$GLOBAL_DIR/skills/ponytail"
      cp -L "$SKILL_RESOLVED" "$TARGET"
      ;;
    rules)
      TARGET="$GLOBAL_DIR/rules/ponytail.md"
      echo "→ Installing rules globally at $TARGET"
      mkdir -p "$GLOBAL_DIR/rules"
      cp -L "$RULES_RESOLVED" "$GLOBAL_DIR/rules/ponytail.md"
      ;;
  esac
else
  # Workspace — detect project root (look for .cline or .git)
  PROJECT_ROOT=""
  if [[ -d .cline ]]; then
    PROJECT_ROOT="."
  elif [[ -d .git ]]; then
    PROJECT_ROOT="."
  fi

  if [[ -z "$PROJECT_ROOT" ]]; then
    echo "⚠ No .cline/ or .git/ found in current directory."
    read -rp "Install here anyway? [y/N]: " confirm
    [[ "$confirm" =~ ^[yY] ]] && PROJECT_ROOT="." || { echo "Aborted."; exit 1; }
  fi

  case "$MODE" in
    skill)
      TARGET="$PROJECT_ROOT/.cline/skills/ponytail/SKILL.md"
      echo "→ Installing skill at $TARGET"
      mkdir -p "$PROJECT_ROOT/.cline/skills/ponytail"
      cp -L "$SKILL_RESOLVED" "$TARGET"
      ;;
    rules)
      TARGET="$PROJECT_ROOT/.clinerules/ponytail.md"
      echo "→ Installing rules at $TARGET"
      mkdir -p "$PROJECT_ROOT/.clinerules"
      cp -L "$RULES_RESOLVED" "$TARGET"
      ;;
  esac
fi

# ── Verify ───────────────────────────────────────────────────────────────
if [[ -e "$TARGET" ]]; then
  echo "✅ Installed: $TARGET"
  echo ""
  echo "Next steps:"
  if [[ "$MODE" == "skill" ]]; then
    echo "  1. Open Cline"
    echo "  2. Click the scale icon → Skills tab"
    echo "  3. Verify 'ponytail' is listed and enabled"
    echo "  4. Try: /ponytail ultra"
  else
    echo "  1. Open Cline"
    echo "  2. Click the scale icon → Rules tab"
    echo "  3. Toggle 'ponytail' on"
    echo "  4. Ponytail's ladder is now always active"
  fi
else
  echo "❌ Installation failed: $TARGET not found"
  exit 1
fi