# CLAUDE.md — downstream Claude Code template

Use this file to standardize Claude Code behavior for the project.

## Start-of-task workflow

1. Read `AGENTS.md` first.
2. Read `docs/PROJECT_HANDOFF.md` or `docs/AGENT_HANDOFF.md` if available.
3. Use project-local instructions over global assumptions.
4. For non-trivial changes, write a short plan before editing files.
5. Confirm the intended scope and stay inside the repository unless explicitly instructed otherwise.

## Change-management rules

- Do not silently change architecture.
- Do not introduce dependencies unless the dependency is justified and documented.
- Prefer small, reviewable changes.
- Run the documented test and build commands when practical.
- Summarize assumptions, risks, and follow-up work.

## Python workflows

Use `uv` for all Python project workflows unless a documented legacy exception exists in `AGENTS.md` or `CLAUDE.md`.

Default commands:

- `uv sync`
- `uv run python path/to/script.py`
- `uv run pytest`
- `uv add <package>`
- `uv remove <package>`
- `uv run uvicorn app.main:app --reload`

Do not use direct `pip`, direct `python`, direct `pytest`, or manual virtualenv activation for project workflows unless a documented legacy exception provides reason, scope, and migration plan.

## Public computer mode

When working from a public or shared computer:

- Prefer Codex Cloud, Claude browser workflows, GitHub Codespaces, or devcontainers.
- Avoid local clones when possible.
- Do not store secrets, tokens, cookies, credentials, or persistent agent state locally.
- Do not approve commands touching home directories, SSH credentials, cloud credentials, browser profiles, Desktop, Downloads, or credential stores.
- Do not perform global installs or credential-helper changes.
- Clean disposable workspaces after use.

## Optional plugins and skills

The `superpowers`, `gstack`, and `ui-ux-pro-max` capabilities may be available in some environments, but do not assume they are installed.

- Do not auto-install plugins.
- Do not clone plugin repositories automatically.
- Ask for explicit project-local instructions before relying on optional plugins.
- Use `superpowers` for planning, TDD, code review, and finishing-branch workflows when the project explicitly enables it.
- Use `ui-ux-pro-max` for UI/UX generation, design-system reasoning, and accessibility review when the project explicitly enables it.
- Use `gstack` for product planning, engineering/design review, browser QA, security review, and shipping workflows when the project explicitly enables it.

## gstack browser policy

When gstack is available, use `/browse`, `/open-gstack-browser`, `/qa`, and `/setup-browser-cookies` with Chrome as the default browser target. Do not silently choose Arc, Brave, Edge, Firefox, Safari, or personal browser profiles.

On public computers, do not import cookies and do not connect to a personal Chrome profile.
