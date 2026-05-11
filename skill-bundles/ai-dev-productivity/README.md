# ai-dev-productivity skill bundle

This workspace-local bundle integrates `superpowers`, `gstack`, and `ui-ux-pro-max` at the policy, routing, and adapter level.

It does **not** clone, vendor, install, or auto-bootstrap any third-party skill repository. v1 is metadata-only and exists to help downstream projects consistently decide when each optional skill should be used.

## What this bundle provides

- A single recommended integration point for AI development productivity skills.
- Routing rules for engineering, UI/UX, frontend review, browser QA, and pre-merge workflows.
- Safety rules for public computers and disposable workspaces.
- Adapter snippets for Claude Code, Codex, and generic agent instructions.
- Install-impact metadata describing what upstream installation methods may affect.

## Included skill metadata

- `skills/superpowers.yaml` — non-trivial engineering workflow, systematic debugging, TDD, refactoring, and plan-first workflow.
- `skills/ui-ux-pro-max.yaml` — design system, landing page, dashboard, mobile UI, and visual direction work before frontend implementation.
- `skills/gstack.yaml` — plan/design review, post-implementation design review, browser QA, pre-merge review, and shipping workflow.

## Recommended routing sequence

1. Use `superpowers` for non-trivial engineering tasks, systematic debugging, TDD, refactoring, and plan-first workflow.
2. Use `ui-ux-pro-max` before frontend implementation when design system, landing page, dashboard, mobile UI, or visual direction is needed.
3. Use `gstack /plan-design-review` before frontend implementation when a UI plan exists.
4. Use `gstack /design-review` after implementation on a live site.
5. Use `gstack /review` or `gstack /ship` before PR merge if installed.

## Public-computer posture

Public-computer workflows should treat this bundle as documentation only:

- No global installation.
- No writes to `~/.claude`, `~/.codex`, `~/.gstack`, `~/.config`, `~/.npm`, or credential stores.
- No automatic `npm install -g`.
- No automatic third-party repository clone.
- Any workflow creating reports, screenshots, telemetry, context files, or commits requires explicit approval.
- Prefer Codex Cloud, GitHub Codespaces, or devcontainer for experiments.

## How to use in downstream projects

Copy the relevant adapter snippet into the downstream project's agent instruction file:

- Claude Code: `adapters/claude/CLAUDE_SNIPPET.md`
- Codex / AGENTS.md: `adapters/codex/AGENTS_SNIPPET.md`
- Generic agents: `adapters/generic/TOOL_ROUTING.md`

Do not copy third-party source code into this repository or into downstream projects through this bundle.
