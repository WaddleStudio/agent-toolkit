#!/usr/bin/env bash
set -euo pipefail

check_cmd() {
  name="$1"
  hint="$2"
  if command -v "$name" >/dev/null 2>&1; then
    resolved="$(command -v "$name")"
    printf 'ok      %-12s %s\n' "$name" "$resolved"
  else
    printf 'missing %-12s %s\n' "$name" "$hint"
  fi
}

cat <<'MSG'
agent-toolkit third-party skills doctor

This is a read-only environment check. It does not install tools, clone repositories, write to HOME, modify agent config, or touch browser profiles.

Core checks:
MSG

check_cmd git "required by gstack and most project workflows"
check_cmd node "required by ui-ux-pro-max CLI; required by gstack on Windows"
check_cmd npm "required for uipro-cli install if using ui-ux-pro-max CLI"
check_cmd python3 "required by ui-ux-pro-max search/design-system scripts"
check_cmd bun "required by gstack setup/build; upstream requires Bun v1.0+"
check_cmd claude "required if installing Claude Code skills/plugins"
check_cmd codex "required if installing Codex CLI plugins/skills"
check_cmd google-chrome "Chrome default for gstack browser policy when available"
check_cmd chrome "Chrome default alias on some systems"
check_cmd chromium "Chromium fallback for Chrome-compatible local testing"

cat <<'MSG'

Skill-specific notes:
- superpowers: install through each target agent host marketplace; no auto-install in this toolkit.
- ui-ux-pro-max: CLI path uses npm/uipro-cli and Python 3.x; no global install on public computers.
- gstack: requires Git + Bun; Windows also needs Node.js; browser workflows default to Chrome/Chromium-compatible behavior in this toolkit.

See docs/THIRD_PARTY_SKILLS.md for installation and usage commands.
MSG
