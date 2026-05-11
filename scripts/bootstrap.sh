#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage:
  scripts/bootstrap.sh [--apply]

v1 is intentionally dry-run only. --apply is accepted as a placeholder but refuses real installation.
USAGE
}

apply="false"
while [ "$#" -gt 0 ]; do
  case "$1" in
    --apply)
      apply="true"
      shift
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

cat <<'MSG'
agent-toolkit bootstrap v1

Dry-run plan for a future bootstrap:
- validate git
- validate uv
- validate node/npm
- validate Codex CLI
- validate Claude Code
- copy templates into downstream projects
- sync skills metadata
- validate optional third-party skill prerequisites with scripts/skills-doctor.sh
- print optional third-party manual install plans with scripts/skills-plan.sh

Safety constraints in v1:
- no packages are installed
- no files are written to HOME
- no third-party repositories are cloned
- no global machine state is modified
MSG

if [ "$apply" = "true" ]; then
  cat <<'MSG'

--apply was provided, but real installation is intentionally not implemented in v1.
Refusing to install tools, modify HOME, clone repositories, or change global state.
MSG
fi
