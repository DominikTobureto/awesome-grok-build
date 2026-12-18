#!/usr/bin/env bash
# Install awesome-grok-build skills into your project.
# Usage: curl -fsSL https://raw.githubusercontent.com/DominikTobureto/awesome-grok-build/main/install.sh | bash
# Or:    curl -fsSL https://raw.githubusercontent.com/DominikTobureto/awesome-grok-build/main/install.sh | bash -s -- --agents=fullstack --ignore=default
# Or:    bash install.sh [--agents=fullstack|library|docs|security|skip] [--ignore=default|node|python|skip] [--skills-only] [--core-only] [target-directory]

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
NC='\033[0m'

say()  { printf "${BOLD}%b${NC}\n" "$*"; }
ok()   { printf "${GREEN}  ✓${NC} %s\n" "$*"; }
warn() { printf "${YELLOW}  ⚠${NC} %s\n" "$*"; }
err()  { printf "${RED}  ✗${NC} %s\n" "$*"; }

usage() {
  cat <<'EOF'
Usage: bash install.sh [flags] [target-directory]

Flags:
  --agents=fullstack|library|docs|security|skip   AGENTS.md template (no prompt)
  --ignore=default|node|python|skip             .grokignore variant (no prompt)
  --skills-only                                 install skills only, skip AGENTS.md/.grokignore
  --core-only                                   skip the consensus-search community skill
  -h, --help                                    show this help

Without flags, an interactive terminal gets menus; a piped install
(curl ... | bash) skips AGENTS.md/.grokignore and tells you which flags to use.
EOF
}

AGENTS_CHOICE=""
IGNORE_CHOICE=""
SKILLS_ONLY=0
CORE_ONLY=0
TARGET=""

while [ $# -gt 0 ]; do
  case "$1" in
    --agents=*) AGENTS_CHOICE="${1#--agents=}" ;;
    --ignore=*) IGNORE_CHOICE="${1#--ignore=}" ;;
    --skills-only) SKILLS_ONLY=1 ;;
    --core-only) CORE_ONLY=1 ;;
    -h|--help) usage; exit 0 ;;
    --*) err "Unknown flag: $1"; usage; exit 1 ;;
    *)
      if [ -z "$TARGET" ]; then
        TARGET="$1"
      else
        err "Unexpected argument: $1 (target already set to '$TARGET')"
        exit 1
      fi
      ;;
  esac
  shift
done
TARGET="${TARGET:-.}"

case "$AGENTS_CHOICE" in
  ""|fullstack|library|docs|security|skip) ;;
  *) err "Invalid --agents value: '$AGENTS_CHOICE' (use fullstack|library|docs|security|skip)"; exit 1 ;;
esac
case "$IGNORE_CHOICE" in
  ""|default|node|python|skip) ;;
  *) err "Invalid --ignore value: '$IGNORE_CHOICE' (use default|node|python|skip)"; exit 1 ;;
esac

INTERACTIVE=0
if [ -t 0 ]; then INTERACTIVE=1; fi

REPO_URL="https://github.com/DominikTobureto/awesome-grok-build.git"
TMP_DIR="$(mktemp -d)"

cleanup() { rm -rf "$TMP_DIR"; }
trap cleanup EXIT

say "\n🚀 awesome-grok-build installer\n"

# --- Clone ---
say "Cloning awesome-grok-build..."
if git clone --depth 1 "$REPO_URL" "$TMP_DIR" 2>/dev/null; then
  ok "Cloned successfully"
else
  err "Failed to clone. Check your git installation and network."
  exit 1
fi

# --- Skills ---
say "\nInstalling skills..."
mkdir -p "$TARGET/.grok/skills"
SKILL_COUNT=0
CONSENSUS_INSTALLED=0
BACKUP_DIR=""
for skill_dir in "$TMP_DIR/.grok/skills/"*; do
  skill_name="$(basename "$skill_dir")"
  [ -f "$skill_dir/SKILL.md" ] || continue
  if [ "$CORE_ONLY" -eq 1 ] && [ "$skill_name" = "consensus-search" ]; then
    warn "consensus-search skipped (--core-only)"
    continue
  fi
  dest="$TARGET/.grok/skills/$skill_name"
  if [ -d "$dest" ]; then
    if [ -z "$BACKUP_DIR" ]; then
      BACKUP_DIR="$TARGET/.grok/skills-backup-$(date +%Y%m%d-%H%M%S)"
      mkdir -p "$BACKUP_DIR"
      say "  Backing up existing skills to $BACKUP_DIR"
    fi
    cp -R "$dest" "$BACKUP_DIR/"
  fi
  cp -R "$skill_dir" "$TARGET/.grok/skills/"
  ok "$skill_name"
  SKILL_COUNT=$((SKILL_COUNT + 1))
  if [ "$skill_name" = "consensus-search" ]; then CONSENSUS_INSTALLED=1; fi
done

if [ "$SKILL_COUNT" -eq 0 ]; then
  warn "No skills found to install."
else
  say "  → ${SKILL_COUNT} skills installed to $TARGET/.grok/skills/"
fi
if [ "$CONSENSUS_INSTALLED" -eq 1 ]; then
  warn "consensus-search requires the free-search MCP server: https://github.com/terry2010/cursor-free-search"
fi

install_agents() {
  case "$1" in
    fullstack) cp "$TMP_DIR/templates/AGENTS.fullstack.md" "$TARGET/AGENTS.md" && ok "Installed AGENTS.fullstack.md" ;;
    library)   cp "$TMP_DIR/templates/AGENTS.library.md"   "$TARGET/AGENTS.md" && ok "Installed AGENTS.library.md" ;;
    docs)      cp "$TMP_DIR/templates/AGENTS.docs.md"      "$TARGET/AGENTS.md" && ok "Installed AGENTS.docs.md" ;;
    security)  cp "$TMP_DIR/templates/AGENTS.security.md"  "$TARGET/AGENTS.md" && ok "Installed AGENTS.security.md" ;;
    skip)      warn "Skipped AGENTS.md" ;;
  esac
}

install_ignore() {
  case "$1" in
    default) cp "$TMP_DIR/templates/grokignore.default" "$TARGET/.grokignore" && ok "Installed grokignore.default" ;;
    node)    cp "$TMP_DIR/templates/grokignore.node"    "$TARGET/.grokignore" && ok "Installed grokignore.node" ;;
    python)  cp "$TMP_DIR/templates/grokignore.python"  "$TARGET/.grokignore" && ok "Installed grokignore.python" ;;
    skip)    warn "Skipped .grokignore" ;;
  esac
}

if [ "$SKILLS_ONLY" -eq 1 ]; then
  say "\n--skills-only: skipping AGENTS.md and .grokignore"
else
  # --- AGENTS.md ---
  say "\nAGENTS.md"
  if [ -f "$TARGET/AGENTS.md" ]; then
    warn "AGENTS.md already exists — skipping."
  elif [ -n "$AGENTS_CHOICE" ]; then
    install_agents "$AGENTS_CHOICE"
  elif [ "$INTERACTIVE" -eq 1 ]; then
    echo ""
    echo "  Pick an AGENTS.md template:"
    echo "    1) Full-stack (SaaS, dashboards)"
    echo "    2) Library / SDK"
    echo "    3) Documentation / awesome list"
    echo "    4) Security-sensitive"
    echo "    5) Skip"
    echo ""
    read -r -p "  Choice [1-5]: " choice
    case "$choice" in
      1) install_agents fullstack ;;
      2) install_agents library ;;
      3) install_agents docs ;;
      4) install_agents security ;;
      5|"") install_agents skip ;;
      *) warn "Invalid choice — skipped AGENTS.md" ;;
    esac
  else
    warn "Non-interactive install: skipped AGENTS.md."
    echo "    Re-run with --agents=fullstack|library|docs|security to install a template."
  fi

  # --- .grokignore ---
  say "\n.grokignore"
  if [ -f "$TARGET/.grokignore" ]; then
    warn ".grokignore already exists — skipping."
  elif [ -n "$IGNORE_CHOICE" ]; then
    install_ignore "$IGNORE_CHOICE"
  elif [ "$INTERACTIVE" -eq 1 ]; then
    echo ""
    echo "  Pick a .grokignore variant:"
    echo "    1) Default (universal)"
    echo "    2) Node.js / TypeScript"
    echo "    3) Python"
    echo "    4) Skip"
    echo ""
    read -r -p "  Choice [1-4]: " choice
    case "$choice" in
      1) install_ignore default ;;
      2) install_ignore node ;;
      3) install_ignore python ;;
      4|"") install_ignore skip ;;
      *) warn "Invalid choice — skipped .grokignore" ;;
    esac
  else
    warn "Non-interactive install: skipped .grokignore."
    echo "    Re-run with --ignore=default|node|python to install a variant."
  fi
fi

# --- Done ---
say "\n✅ Done!"
echo ""
echo "  Next steps:"
echo "    cd $TARGET"
echo "    grok inspect"
echo "    grok"
echo ""
echo "  Try your first prompt:"
echo "    Use repo-health-check. Find the smallest safe PR."
echo ""
