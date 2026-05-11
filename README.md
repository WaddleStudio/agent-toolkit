# agent-toolkit

`agent-toolkit` is a reusable workflow toolkit for safely using AI coding agents across Codex, Claude Code, GitHub Codespaces, public computers, disposable local workspaces, and future multi-project side-project workflows.

It is designed to make agent usage repeatable without turning this repository into an application runtime platform.

## What this repository is

- A set of safety-first instructions for Codex, Claude Code, and similar coding agents.
- A small collection of dry-run scripts for launching safe local agent sessions and cleaning disposable workspaces.
- Reusable downstream templates for `AGENTS.md`, `CLAUDE.md`, and project handoff notes.
- A place to document hard tooling rules, especially Python `uv` enforcement.
- A portable reference for working from public computers, browser environments, Codespaces, and temporary machines.

## What this repository is not

- Not a Kubernetes platform.
- Not a secrets manager.
- Not a production deployment system.
- Not a global machine bootstrapper.
- Not a place to store tokens, credentials, cookies, browser profiles, or agent state.

## Quick start: Codex Cloud

Codex Cloud is the preferred workflow for public or untrusted computers because it avoids local clones and local credential storage.

1. Create or select a GitHub repository.
2. Ask Codex Cloud to make changes on a branch and open a pull request.
3. Review the PR in GitHub.
4. Merge only after verifying files, tests, and safety-sensitive changes.
5. Avoid cloning private code to a public computer unless there is no safer option.

Suggested task prompt:

```text
Use the repository instructions. Work only inside this repo. Do not access secrets or home directories. Make the requested change, run safe checks, commit, and open a PR.
```

See [`docs/CODEX_CLOUD_WORKFLOW.md`](docs/CODEX_CLOUD_WORKFLOW.md) for the full workflow.

## Quick start: local disposable workspace

Use local agent workflows only when browser-based or cloud workflows are not sufficient.

```bash
mkdir -p /tmp/agent-workspace
cd /tmp/agent-workspace
# Clone only the repository you intend to work on.
# Do not place secrets, tokens, or persistent credentials here.
/path/to/agent-toolkit/scripts/codex-safe.sh
```

Before leaving the machine, dry-run cleanup first:

```bash
/path/to/agent-toolkit/scripts/cleanup-public-pc.sh --workspace /tmp/agent-workspace
```

Then explicitly apply cleanup only after reviewing the target:

```bash
/path/to/agent-toolkit/scripts/cleanup-public-pc.sh --workspace /tmp/agent-workspace --apply
```

## Safety model

This toolkit assumes public or shared computers may be untrusted. Safety defaults are intentionally conservative:

- Prefer Codex Cloud, GitHub Codespaces, devcontainers, or disposable local workspaces.
- Do not store secrets, API keys, tokens, cookies, or credential material in this repository.
- Do not modify global Git credential helpers or shell startup files.
- Do not approve agent commands that touch home directories, SSH credentials, cloud credentials, browser profiles, Desktop, Downloads, or credential stores.
- Keep work inside the repository boundary unless explicitly instructed otherwise.
- Scripts default to dry-run or warning-only behavior.

See [`docs/PUBLIC_PC_SAFETY.md`](docs/PUBLIC_PC_SAFETY.md) for the public-computer workflow.

## Python `uv` enforcement summary

Python projects managed with this toolkit use `uv` as a hard default, not a preference.

Allowed default commands include:

```bash
uv sync
uv run python path/to/script.py
uv run pytest
uv add <package>
uv remove <package>
uv run uvicorn app.main:app --reload
```

Forbidden by default for project workflows:

- `pip install -r requirements.txt`
- `pip install <package>`
- `python -m venv`
- virtualenv activation commands
- direct `python script.py`
- direct `pytest`

Legacy exceptions must be documented in the target repository with reason, scope, and migration plan. See [`docs/UV_ENFORCEMENT.md`](docs/UV_ENFORCEMENT.md).

## Repository layout

```text
scripts/                  Safe dry-run workflow scripts
templates/                Reusable downstream AGENTS.md, CLAUDE.md, and handoff templates
docs/                     Workflow, safety, Codex Cloud, uv, and future platform notes
skills.lock.example       Metadata-only skill registry example
tooling-rules.example.yaml Example hard tooling rules
docs/THIRD_PARTY_SKILLS.md Third-party skills setup notes
docs/SKILLS_STRATEGY.md Skill bundle strategy
docs/SKILL_PORTABILITY.md Skill portability policy
skill-bundles/ai-dev-productivity/ Workspace-local integrated skill bundle
```

## Third-party skills and integrated skill bundle

This toolkit uses [`skill-bundles/ai-dev-productivity/`](skill-bundles/ai-dev-productivity/) as the recommended integration point for `superpowers`, `ui-ux-pro-max`, and `gstack`. The bundle only integrates policy, routing, adapter, install-impact, and public-computer guidance. It does not clone, vendor, install, or auto-bootstrap third-party skill repositories in v1.

Bundle routing summary:

- `superpowers`: non-trivial engineering tasks, systematic debugging, TDD, refactoring, and plan-first workflow.
- `ui-ux-pro-max`: frontend implementation that needs a design system, landing page, dashboard, mobile UI, or visual direction.
- `gstack /plan-design-review`: before frontend implementation when a UI plan exists.
- `gstack /design-review`: after implementation on a live site.
- `gstack /review` or `gstack /ship`: before PR merge when gstack is installed.

```bash
scripts/skills-doctor.sh
scripts/skills-plan.sh --tool all
```

Public computers still forbid global installs, automatic `npm install -g`, automatic third-party clones, and writes to `~/.claude`, `~/.codex`, `~/.gstack`, `~/.config`, `~/.npm`, or credential stores. See [`docs/SKILLS_STRATEGY.md`](docs/SKILLS_STRATEGY.md), [`docs/SKILL_PORTABILITY.md`](docs/SKILL_PORTABILITY.md), and [`docs/THIRD_PARTY_SKILLS.md`](docs/THIRD_PARTY_SKILLS.md).

## Future extension points only

The following areas are documented as future work and are not implemented in v1:

- Multi-project side-project workspace orchestration.
- Docker Compose shared runtime helpers.
- More complete downstream template synchronization.
- More complete per-project skill policy validation.

v1 remains focused on AI coding agent workflows, safety rules, public-computer usage, disposable workspaces, uv enforcement, and optional third-party skills documentation.
