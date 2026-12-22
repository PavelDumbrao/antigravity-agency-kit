#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODE="auto"
WORKSPACE_DIR=""
DRY_RUN=false
FORCE=false
RUN_PLUGIN=false

usage() {
  cat <<'USAGE'
AI Agency Kit installer for Google Antigravity (macOS / Linux)

Usage:
  bash install.sh [options]

Options:
  --workspace <dir>   Scaffold AI agency workspace (agency/, .agents/, AGENTS.md) in <dir>
  --global            Install skills, rules, and agents globally into ~/.gemini/config and ~/.agents/skills
  --plugin            Install this repo as an official Antigravity plugin via `agy plugin install`
  --all               Install plugin (if agy exists) + scaffold workspace
  --force             Overwrite existing template files in agency/ (creates .bak backup first)
  --dry-run           Show what would be done without modifying files
  -h, --help          Show this help

Examples:
  bash install.sh --plugin
  bash install.sh --workspace "$HOME/my-ai-agency"
  bash install.sh --all --workspace "$HOME/my-ai-agency"
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --workspace)
      if [[ $# -lt 2 ]]; then
        echo "ERROR: --workspace requires a directory path" >&2
        exit 1
      fi
      WORKSPACE_DIR="$2"
      MODE="workspace"
      shift 2
      ;;
    --global)
      MODE="global"
      shift
      ;;
    --plugin)
      RUN_PLUGIN=true
      MODE="plugin"
      shift
      ;;
    --all)
      RUN_PLUGIN=true
      MODE="all"
      shift
      ;;
    --force)
      FORCE=true
      shift
      ;;
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "ERROR: Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

# Default interactive-friendly behavior: prefer plugin if agy CLI is installed, else workspace
if [[ "$MODE" == "auto" ]]; then
  if command -v agy >/dev/null 2>&1; then
    RUN_PLUGIN=true
  fi
  WORKSPACE_DIR="$HOME/my-ai-agency"
  MODE="all"
elif [[ "$MODE" == "all" && -z "$WORKSPACE_DIR" ]]; then
  WORKSPACE_DIR="$HOME/my-ai-agency"
fi

TS="$(date +%Y%m%d-%H%M%S)"

run_cmd() {
  if [[ "$DRY_RUN" == "true" ]]; then
    echo "[dry-run] $*"
  else
    "$@"
  fi
}

backup_if_exists() {
  local target="$1"
  if [[ -e "$target" ]]; then
    echo "  ↪ backup: $target -> ${target}.bak-${TS}"
    run_cmd cp -R "$target" "${target}.bak-${TS}"
  fi
}

copy_file_safe() {
  local src="$1"
  local dst="$2"
  local dst_dir
  dst_dir="$(dirname "$dst")"
  run_cmd mkdir -p "$dst_dir"
  if [[ -e "$dst" && "$FORCE" != "true" ]]; then
    echo "  ⏭ kept existing: $dst (use --force to replace with backup)"
    return 0
  fi
  if [[ -e "$dst" ]]; then
    backup_if_exists "$dst"
  fi
  run_cmd cp "$src" "$dst"
  echo "  ✅ $dst"
}

copy_tree() {
  local src_dir="$1"
  local dst_dir="$2"
  run_cmd mkdir -p "$dst_dir"
  if [[ "$DRY_RUN" == "true" ]]; then
    echo "[dry-run] copy $src_dir/* -> $dst_dir/"
    return 0
  fi
  (cd "$src_dir" && find . -type f ! -name '*.env' ! -name '*.pyc' ! -name '.DS_Store' ! -path '*/__pycache__/*' -print0) | while IFS= read -r -d '' rel; do
    rel="${rel#./}"
    mkdir -p "$dst_dir/$(dirname "$rel")"
    cp "$src_dir/$rel" "$dst_dir/$rel"
  done
  echo "  ✅ synced $dst_dir/"
}

ensure_gitignore() {
  local ws="$1"
  local gi="$ws/.gitignore"
  local marker="# AI Agency Kit safety"
  if [[ "$DRY_RUN" == "true" ]]; then
    echo "[dry-run] ensure safety ignores in $gi"
    return 0
  fi
  touch "$gi"
  if ! grep -q "$marker" "$gi"; then
    cat >> "$gi" <<'EOF'

# AI Agency Kit safety
.env
.env.*
!.env.example
agency/private/
agency/secrets/
*.bak-*
EOF
    echo "  ✅ updated $gi"
  fi
}

install_plugin() {
  echo "Installing official Antigravity plugin from $SCRIPT_DIR..."
  if ! command -v agy >/dev/null 2>&1; then
    echo "  ⚠ 'agy' CLI not found. Skipping plugin install (workspace/global files still work in Antigravity App)."
    return 0
  fi
  if [[ "$DRY_RUN" == "true" ]]; then
    echo "[dry-run] agy plugin install \"$SCRIPT_DIR\""
    return 0
  fi
  agy plugin install "$SCRIPT_DIR"
  echo "  ✅ plugin installed: antigravity-agency-kit"
}

write_rule_with_frontmatter() {
  local src="$1"
  local dst="$2"
  local dst_dir
  dst_dir="$(dirname "$dst")"
  run_cmd mkdir -p "$dst_dir"
  if [[ -e "$dst" && "$FORCE" != "true" ]]; then
    echo "  ⏭ kept existing: $dst (use --force to replace with backup)"
    return 0
  fi
  if [[ -e "$dst" ]]; then
    backup_if_exists "$dst"
  fi
  if [[ "$DRY_RUN" == "true" ]]; then
    echo "[dry-run] write $dst with always_on frontmatter"
    return 0
  fi
  {
    cat <<'HDR'
---
trigger: always_on
description: "AI Agency Kit core coach and proactive Antigravity feature guide"
---

HDR
    cat "$src"
  } > "$dst"
  echo "  ✅ $dst"
}

install_global() {
  echo "Installing AI Agency Kit globally..."
  local skills_dir="$HOME/.agents/skills"
  local config_dir="$HOME/.gemini/config"
  copy_tree "$SCRIPT_DIR/skills" "$skills_dir"
  copy_tree "$SCRIPT_DIR/agents" "$config_dir/agents"
  copy_file_safe "$SCRIPT_DIR/rules/subscription-coach.md" "$config_dir/rules/subscription-coach.md"
  write_rule_with_frontmatter "$SCRIPT_DIR/rules/AGENTS.md" "$config_dir/rules/ai-agency-kit.md"
  echo ""
  echo "Note: for best cross-surface discovery and Marketplace-style UI, prefer installing as a plugin:"
  echo "  agy plugin install \"$SCRIPT_DIR\""
}

install_workspace() {
  local ws="$1"
  echo "Scaffolding AI Agency workspace in: $ws"
  run_cmd mkdir -p "$ws/.agents/skills" "$ws/.agents/rules" "$ws/.agents/agents" "$ws/agency/playbooks"

  # Workspace customizations (so Remote Agents and teammates get everything via Git too)
  copy_tree "$SCRIPT_DIR/skills" "$ws/.agents/skills"
  copy_tree "$SCRIPT_DIR/agents" "$ws/.agents/agents"
  copy_file_safe "$SCRIPT_DIR/rules/subscription-coach.md" "$ws/.agents/rules/subscription-coach.md"

  # Root AGENTS.md (copy full always-on rule so it works standalone in any folder)
  if [[ -f "$ws/AGENTS.md" && "$FORCE" != "true" ]]; then
    echo "  ⏭ kept existing: $ws/AGENTS.md (saved agency rules at $ws/.agents/rules/ai-agency-kit.md)"
    write_rule_with_frontmatter "$SCRIPT_DIR/rules/AGENTS.md" "$ws/.agents/rules/ai-agency-kit.md"
  else
    copy_file_safe "$SCRIPT_DIR/rules/AGENTS.md" "$ws/AGENTS.md"
  fi

  # Starter agency/ state files (never overwrite user data without --force)
  local tpl
  for tpl in profile.md plan.md services.md pipeline.md roadmap-30-days.md; do
    copy_file_safe "$SCRIPT_DIR/templates/agency/$tpl" "$ws/agency/$tpl"
  done
  copy_file_safe "$SCRIPT_DIR/templates/agency/playbooks/client-intake.md" "$ws/agency/playbooks/client-intake.md"

  ensure_gitignore "$ws"
}

echo "=== AI Agency Kit for Google Antigravity ==="
if [[ "$RUN_PLUGIN" == "true" ]]; then
  install_plugin
fi
if [[ "$MODE" == "global" ]]; then
  install_global
fi
if [[ "$MODE" == "workspace" || "$MODE" == "all" ]]; then
  install_workspace "$WORKSPACE_DIR"
fi

echo ""
echo "🎉 Готово!"
if [[ -n "$WORKSPACE_DIR" ]]; then
  echo "Дальнейшие шаги:"
  echo "  1. Открой папку '$WORKSPACE_DIR' в Google Antigravity App (или запусти 'agy' внутри неё)."
  echo "  2. Отправь первую команду: /agency-start"
else
  echo "Дальнейшие шаги:"
  echo "  1. Открой свой проект в Google Antigravity App (или перезапусти сессию / run '/skills reload' в CLI)."
  echo "  2. Отправь первую команду: /agency-start"
fi
