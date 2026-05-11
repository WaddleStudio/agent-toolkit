#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage:
  scripts/skills-plan.sh [--tool superpowers|ui-ux-pro-max|gstack|all]

Prints manual installation and usage commands only. It does not install tools, clone repositories, write to HOME, modify agent config, or touch browser profiles.
USAGE
}

tool="all"
while [ "$#" -gt 0 ]; do
  case "$1" in
    --tool)
      if [ "$#" -lt 2 ]; then
        echo "Error: --tool requires a value." >&2
        usage
        exit 1
      fi
      tool="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: unknown argument: $1" >&2
      usage
      exit 1
      ;;
  esac
done

print_superpowers() {
  cat <<'MSG'
## superpowers
Source: https://github.com/obra/superpowers
Safety: manual install only; install separately for each agent host.

Claude Code official marketplace:
  /plugin install superpowers@claude-plugins-official

Claude Code Superpowers marketplace:
  /plugin marketplace add obra/superpowers-marketplace
  /plugin install superpowers@superpowers-marketplace

Codex CLI / Codex App:
  /plugins
  search: superpowers
  select: Install Plugin

Usage: planning, TDD, review, finishing-branch workflows when installed.
MSG
}

print_ui_ux_pro_max() {
  cat <<'MSG'
## ui-ux-pro-max
Source: https://github.com/nextlevelbuilder/ui-ux-pro-max-skill
Safety: manual install only; avoid --global on public computers.
Environment: node, npm, python3, target AI assistant host.

Claude Code marketplace:
  /plugin marketplace add nextlevelbuilder/ui-ux-pro-max-skill
  /plugin install ui-ux-pro-max@ui-ux-pro-max-skill

CLI install on trusted personal machine:
  npm install -g uipro-cli
  cd /path/to/your/project
  uipro init --ai claude
  uipro init --ai codex

Usage examples:
  Build a landing page for my SaaS product
  /ui-ux-pro-max Build a landing page for my SaaS product
MSG
}

print_gstack() {
  cat <<'MSG'
## gstack
Source: https://github.com/garrytan/gstack
Safety: manual install only; do not install or import cookies on public computers.
Environment: git, bun v1.0+, Claude Code or Codex CLI; Windows also needs node.
Default browser policy in this toolkit: chrome / Chromium-compatible behavior.

Claude Code install on trusted personal machine:
  git clone --single-branch --depth 1 https://github.com/garrytan/gstack.git ~/.claude/skills/gstack
  cd ~/.claude/skills/gstack
  ./setup

Codex host install on trusted personal machine:
  git clone --single-branch --depth 1 https://github.com/garrytan/gstack.git ~/gstack
  cd ~/gstack
  ./setup --host codex

Usage examples:
  /office-hours
  /plan-ceo-review
  /review
  /qa https://staging.example.com
  /browse https://example.com
  /open-gstack-browser
  /ship

Browser rule: default to Chrome terminology and Chrome/Chromium-compatible workflows. Do not silently choose Arc, Brave, Edge, Firefox, Safari, or personal browser profiles.
MSG
}

case "$tool" in
  superpowers)
    print_superpowers
    ;;
  ui-ux-pro-max)
    print_ui_ux_pro_max
    ;;
  gstack)
    print_gstack
    ;;
  all)
    print_superpowers
    echo
    print_ui_ux_pro_max
    echo
    print_gstack
    ;;
  *)
    echo "Error: unsupported tool: $tool" >&2
    usage
    exit 1
    ;;
esac
