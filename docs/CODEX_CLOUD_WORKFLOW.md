# Codex Cloud workflow

Codex Cloud is the primary workflow for this toolkit because it reduces the need to clone code, store credentials, or run tools on public computers.

## Basic flow

1. Create a GitHub repository or select an existing one.
2. Ask Codex Cloud to make the change on a branch.
3. Ask Codex Cloud to commit and create a pull request.
4. Review the pull request in GitHub.
5. Merge only after verifying the diff, tests, and safety-sensitive changes.
6. Avoid a local clone on public computers unless the task cannot be completed through cloud review.

## Recommended task prompt style

Use prompts that define scope, safety boundaries, testing expectations, and PR behavior.

```text
Read AGENTS.md first. Work only inside this repository. Do not access HOME, SSH keys, cloud credentials, browser profiles, Desktop, Downloads, credential stores, or files outside the repository. Do not persist secrets. Make the requested change, run safe checks, commit your changes, and open a PR with a summary and tests.
```

For larger tasks, include:

- Objective.
- Files or areas likely involved.
- Constraints and non-goals.
- Required tests or checks.
- Whether documentation updates are expected.
- Whether new dependencies are allowed.

## PR review checklist

Before merging a Codex Cloud PR, verify:

- The diff only changes intended files.
- No secrets, tokens, cookies, credentials, or machine-specific paths were added.
- Scripts are dry-run by default when destructive actions are possible.
- Shell scripts use `#!/usr/bin/env bash` and `set -euo pipefail`.
- Python workflows use `uv` unless a documented legacy exception exists.
- No global installs, credential-helper changes, or home-directory writes were introduced.
- Tests and checks were run or limitations were documented.
- Kubernetes, Argo CD, or pod-management support was not implemented unless explicitly requested.
