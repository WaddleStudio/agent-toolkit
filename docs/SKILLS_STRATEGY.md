# Skills strategy

`agent-toolkit` uses `skill-bundles/ai-dev-productivity/` as the recommended integration point for optional third-party AI development skills.

The bundle integrates these tools at the policy, routing, and adapter level:

- `superpowers`
- `gstack`
- `ui-ux-pro-max`

It does not clone, vendor, install, or auto-bootstrap their upstream repositories.

## Why use a bundle

A bundle gives downstream projects one stable place to define:

- Which optional skill should be used for each task type.
- What safety rules apply on public computers.
- What installation impacts are known before a user manually installs upstream tools.
- Which snippets should be copied into `AGENTS.md`, `CLAUDE.md`, or generic agent instructions.

## Recommended routing

- Use `superpowers` for non-trivial engineering tasks, systematic debugging, TDD, refactoring, and plan-first workflow.
- Use `ui-ux-pro-max` before frontend implementation when a design system, landing page, dashboard, mobile UI, or visual direction is needed.
- Use `gstack /plan-design-review` before frontend implementation when a UI plan exists.
- Use `gstack /design-review` after implementation on a live site.
- Use `gstack /review` or `gstack /ship` before PR merge if installed.

## v1 safety position

v1 is metadata-only:

- No vendored third-party source.
- No global installation on public computers.
- No writes to `~/.claude`, `~/.codex`, `~/.gstack`, `~/.config`, `~/.npm`, or credential stores.
- No automatic `npm install -g`.
- No automatic clone of third-party repositories.
- Any workflow creating reports, screenshots, telemetry, context files, or commits requires explicit approval.
- Prefer Codex Cloud, GitHub Codespaces, or devcontainer for experiments.

## Files to review

- `skill-bundles/ai-dev-productivity/bundle.yaml`
- `skill-bundles/ai-dev-productivity/routing.md`
- `skill-bundles/ai-dev-productivity/install-impact.yaml`
- `skill-bundles/ai-dev-productivity/public-computer-policy.md`
- `skill-bundles/ai-dev-productivity/adapters/`
