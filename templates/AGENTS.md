# AGENTS.md — downstream project template

Use this template as the starting point for project-local AI coding agent instructions. Replace placeholder text with project-specific details.

## Project context

- Project name: `<project-name>`
- Purpose: `<short description>`
- Primary language/framework: `<language/framework>`
- Important directories: `<paths>`
- Architecture notes: `<notes>`

## Setup commands

Document project setup commands here. For Python projects, use `uv sync`.

```bash
uv sync
```

## Test commands

Document test commands here. For Python projects, use `uv run pytest`.

```bash
uv run pytest
```

## Build commands

Document build commands here.

```bash
# Example: npm run build
```

## Security rules

- Do not read, write, or modify files outside this repository unless explicitly instructed.
- Do not access home directories, SSH keys, cloud credentials, browser profiles, Desktop, Downloads, or credential stores.
- Do not persist secrets, tokens, cookies, API keys, or credentials to disk.
- Do not run `sudo`.
- Do not run `curl | bash`.
- Do not modify Git credential helpers.
- Do not introduce new dependencies unless justified in the change summary.

## Python uv Enforcement

Python projects MUST use `uv`.

Required commands:

- Dependency install: `uv sync`
- Run Python script: `uv run python path/to/script.py`
- Run tests: `uv run pytest`
- Add dependency: `uv add <package>`
- Remove dependency: `uv remove <package>`
- Run FastAPI app if applicable: `uv run uvicorn app.main:app --reload`

Forbidden by default:

- `pip install -r requirements.txt`
- `pip install <package>`
- `python -m venv`
- `source .venv/bin/activate`
- `.venv\Scripts\Activate.ps1`
- direct `python script.py`
- direct `pytest`

Legacy exceptions are allowed only when this repository explicitly documents the exception in `AGENTS.md` or `CLAUDE.md` with reason, scope, and migration plan.

Example exception format:

```markdown
### Legacy Python tooling exception

- Reason: `<why uv cannot be used yet>`
- Scope: `<specific commands, directories, or workflows>`
- Migration plan: `<steps and target outcome to move to uv>`
```

## Public computer rules

- Prefer Codex Cloud or browser-based workflows.
- If local work is required, use a disposable workspace.
- Do not store secrets locally.
- Do not use global installs.
- Do not approve commands that touch home directories or credential directories.
- Clean the disposable workspace after use.

## Agent handoff rules

- Update `docs/AGENT_HANDOFF.md` or `docs/PROJECT_HANDOFF.md` when a task leaves follow-up work.
- Include current branch, last completed work, next steps, known issues, commands run, and files changed.
- Do not silently change architecture or project direction.
