# AGENTS.md — agent-toolkit repository instructions

These instructions apply to the entire repository.

## Repository purpose

This repository is an agent workflow toolkit for safely bootstrapping, documenting, and governing AI coding agent usage across multiple repositories. It is not an application runtime platform, secrets manager, production deployment system, or Kubernetes platform.

## Strict public-computer safety rules

- Prefer Codex Cloud, GitHub Codespaces, devcontainers, or disposable workspaces over local public-computer clones.
- Do not store secrets, API keys, tokens, cookies, browser profile data, SSH keys, cloud credentials, or credential-store data in this repository.
- Do not add machine-specific paths or personal configuration.
- Do not use global installs as part of repository workflows.
- Do not leave generated agent state, cloned code, caches, or local logs on public computers.
- Destructive cleanup must be dry-run by default and require explicit confirmation or an explicit `--apply` flag.

## Repository boundary rules

Agents must follow these boundaries unless the user explicitly instructs otherwise in the current task:

- Do not read, write, or modify files outside this repository.
- Do not access `$HOME`, `~/.ssh`, `~/.aws`, `~/.config`, `~/.claude`, `~/.codex`, browser profiles, Desktop, Downloads, or credential stores.
- Do not run `sudo`.
- Do not run `curl | bash` or equivalent remote-code execution installers.
- Do not modify Git credential helpers.
- Do not persist tokens, API keys, credentials, cookies, or secret material to disk.
- Do not clone third-party repositories automatically.

## Codex Cloud workflow rules

- Codex Cloud is the preferred workflow for public computers and untrusted machines.
- Ask Codex Cloud to work inside the target repository, commit changes, and open a pull request.
- Review the pull request before merge, especially scripts, credentials handling, CI changes, and dependency changes.
- Avoid local clones on public computers when Codex Cloud can complete the task.

## Local Codex CLI safety rules

- Launch local Codex from the repository root.
- Prefer `scripts/codex-safe.sh`, which uses workspace-write sandboxing and always asks for approval.
- Do not approve commands that touch home directories, SSH credentials, cloud credentials, browser profiles, Desktop, Downloads, credential stores, or global machine configuration.
- Do not approve global package installs or credential-helper changes.

## Python uv enforcement rules

Python projects must use `uv` by default.

Required default commands:

- Install dependencies: `uv sync`
- Run Python scripts: `uv run python path/to/script.py`
- Run tests: `uv run pytest`
- Add dependencies: `uv add <package>`
- Remove dependencies: `uv remove <package>`
- Run FastAPI development server when applicable: `uv run uvicorn app.main:app --reload`

Forbidden by default:

- `pip install -r requirements.txt`
- `pip install <package>`
- `python -m venv`
- `source .venv/bin/activate`
- `.venv\Scripts\Activate.ps1`
- direct `python script.py`
- direct `pytest`

Legacy exceptions are allowed only when the target repository documents the exception in `AGENTS.md` or `CLAUDE.md` with reason, scope, and migration plan.

## Third-party skills and bundle rule

`skill-bundles/ai-dev-productivity/` is the recommended integration point for `superpowers`, `ui-ux-pro-max`, and `gstack`. The bundle may define policy, routing, adapters, install-impact metadata, and public-computer rules, but it must remain metadata-only in v1.

Agents must not clone, vendor, install, or auto-bootstrap third-party skill repositories. Scripts must not write to `$HOME`, `~/.claude`, `~/.codex`, `~/.gstack`, `~/.config`, `~/.npm`, browser profiles, or credential stores. Scripts must not run automatic `npm install -g`.

Routing defaults:

- Use `superpowers` for non-trivial engineering tasks, systematic debugging, TDD, refactoring, and plan-first workflow.
- Use `ui-ux-pro-max` before frontend implementation when a design system, landing page, dashboard, mobile UI, or visual direction is needed.
- Use `gstack /plan-design-review` before frontend implementation when a UI plan exists.
- Use `gstack /design-review` after implementation on a live site.
- Use `gstack /review` or `gstack /ship` before PR merge if installed.

Any workflow creating reports, screenshots, telemetry, context files, or commits requires explicit approval. Prefer Codex Cloud, GitHub Codespaces, or devcontainer for experiments. For gstack browser workflows, downstream guidance should default to Chrome / Chromium-compatible behavior and must not use personal browser profiles on public computers.

## Kubernetes, Argo, and pod-management rule

Kubernetes, Argo CD, pod-management, k3s, and VS Code Kubernetes workflows are future work only. Do not implement Kubernetes manifests, Argo CD applications, pod editing flows, or cluster-management scripts in v1 unless explicitly requested by the user.
