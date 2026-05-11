#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage:
  scripts/cleanup-public-pc.sh --workspace /path/to/workspace
  scripts/cleanup-public-pc.sh --workspace /path/to/workspace --apply

Defaults to dry-run. Deletes only children under the provided workspace when --apply is used and typed confirmation is provided.
USAGE
}

workspace=""
apply="false"

while [ "$#" -gt 0 ]; do
  case "$1" in
    --workspace)
      if [ "$#" -lt 2 ]; then
        echo "Error: --workspace requires an absolute path." >&2
        usage
        exit 1
      fi
      workspace="$2"
      shift 2
      ;;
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

if [ -z "$workspace" ]; then
  echo "Error: workspace is required." >&2
  usage
  exit 1
fi

case "$workspace" in
  /*) ;;
  *)
    echo "Error: workspace must be an absolute path." >&2
    exit 1
    ;;
esac

if [ "$workspace" = "/" ]; then
  echo "Error: refusing to target /." >&2
  exit 1
fi

if [ ! -d "$workspace" ]; then
  echo "Error: workspace does not exist or is not a directory: $workspace" >&2
  exit 1
fi

workspace_physical="$(cd "$workspace" && pwd -P)"
home_physical="$(cd "$HOME" && pwd -P)"

if [ -z "$workspace_physical" ] || [ "$workspace_physical" = "/" ]; then
  echo "Error: refusing unsafe workspace: $workspace_physical" >&2
  exit 1
fi

if [ "$workspace_physical" = "$home_physical" ]; then
  echo "Error: refusing to target HOME." >&2
  exit 1
fi

for protected in \
  "$home_physical/.ssh" \
  "$home_physical/.aws" \
  "$home_physical/.config" \
  "$home_physical/.claude" \
  "$home_physical/.codex"
do
  if [ "$workspace_physical" = "$protected" ]; then
    echo "Error: refusing protected credential or agent directory: $workspace_physical" >&2
    exit 1
  fi
done

cat <<MSG
Workspace selected: $workspace_physical
Mode: $(if [ "$apply" = "true" ]; then echo "apply"; else echo "dry-run"; fi)

Cleanup scope:
- temporary cloned repos under the provided workspace
- temporary cache directories under the provided workspace
- generated files under the provided workspace

This script does not clean global machine state and never targets HOME, SSH, AWS, config, Claude, Codex, browser profiles, Desktop, Downloads, or credential stores.
MSG

if find "$workspace_physical" -mindepth 1 -maxdepth 1 -print -quit | grep -q .; then
  echo
  if [ "$apply" = "true" ]; then
    echo "The following entries will be removed:"
  else
    echo "Dry-run: the following entries would be removed:"
  fi
  find "$workspace_physical" -mindepth 1 -maxdepth 1 -print | sort
else
  echo "Error: workspace is empty; refusing cleanup because there is nothing to remove." >&2
  exit 1
fi

if [ "$apply" != "true" ]; then
  echo
  echo "Dry-run only. Re-run with --apply to delete the listed entries after review."
  exit 0
fi

echo
printf 'Type DELETE to permanently remove only the entries listed above: '
read -r confirmation
if [ "$confirmation" != "DELETE" ]; then
  echo "Confirmation did not match. Aborting without deleting anything." >&2
  exit 1
fi

find "$workspace_physical" -mindepth 1 -maxdepth 1 -exec rm -rf -- {} +
echo "Cleanup complete for workspace children only: $workspace_physical"
