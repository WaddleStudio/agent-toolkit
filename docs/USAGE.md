# Usage

This toolkit standardizes safe AI coding agent workflows across cloud agents, Codespaces, disposable local workspaces, and downstream side-project repositories.

## Codex Cloud

Use Codex Cloud as the primary workflow when working from a public computer or any untrusted machine.

1. Create or select a GitHub repository.
2. Give Codex Cloud a scoped task prompt.
3. Ask Codex Cloud to commit changes and open a PR.
4. Review the PR in GitHub.
5. Merge only after tests and safety review pass.

Example prompt:

```text
Read AGENTS.md first. Work only inside this repository. Do not access secrets, home directories, browser profiles, or credential stores. Make the requested change, run safe checks, commit, and open a PR.
```

## GitHub Codespaces

Codespaces is the preferred local-like workflow when Codex Cloud is not enough.

Recommended pattern:

1. Open the target repository in Codespaces.
2. Copy or adapt `templates/AGENTS.md` and `templates/CLAUDE.md` into the target repository.
3. Use repository-local tooling only.
4. Avoid storing long-lived secrets unless GitHub repository or organization policy explicitly allows it.
5. Delete Codespaces that are no longer needed.

## Local disposable workspace

Use a local disposable workspace only when cloud workflows are insufficient.

```bash
mkdir -p /tmp/agent-workspace
cd /tmp/agent-workspace
# Clone only the repository required for the task.
```

From inside the target repository, launch Codex with safe defaults:

```bash
/path/to/agent-toolkit/scripts/codex-safe.sh
```

Before leaving the machine, dry-run cleanup:

```bash
/path/to/agent-toolkit/scripts/cleanup-public-pc.sh --workspace /tmp/agent-workspace
```

Apply cleanup only after reviewing the dry-run output:

```bash
/path/to/agent-toolkit/scripts/cleanup-public-pc.sh --workspace /tmp/agent-workspace --apply
```

## Downstream side project repo setup

Copy templates into the target repository and customize them for the project.

```bash
cp templates/AGENTS.md /path/to/target-repo/AGENTS.md
cp templates/CLAUDE.md /path/to/target-repo/CLAUDE.md
mkdir -p /path/to/target-repo/docs
cp templates/PROJECT_HANDOFF.md /path/to/target-repo/docs/AGENT_HANDOFF.md
```

Customize these files after copying:

- Fill in project context and architecture notes.
- Replace placeholder setup, test, and build commands.
- Document any legacy tooling exceptions.
- Add current handoff state when work is incomplete.

## uv enforcement examples

Python projects must use `uv` by default.

```bash
uv sync
uv run python path/to/script.py
uv run pytest
uv add requests
uv remove requests
uv run uvicorn app.main:app --reload
```

Forbidden by default for project workflows:

```bash
pip install -r requirements.txt
pip install requests
python -m venv .venv
source .venv/bin/activate
python script.py
pytest
```

A target repository may allow a legacy exception only if it documents the reason, scope, and migration plan in `AGENTS.md` or `CLAUDE.md`.
