# Claude Code snippet: ai-dev-productivity bundle

Use this snippet in downstream `CLAUDE.md` files when the project adopts `skill-bundles/ai-dev-productivity` as its optional skill routing policy.

## Optional skill availability

`superpowers`, `ui-ux-pro-max`, and `gstack` may be available in some environments. Do not assume they are installed. Do not auto-install them.

## Routing

- Use `superpowers` for non-trivial engineering tasks, systematic debugging, TDD, refactoring, and plan-first workflow.
- Use `ui-ux-pro-max` before frontend implementation when a design system, landing page, dashboard, mobile UI, or visual direction is needed.
- Use `gstack /plan-design-review` before frontend implementation when a UI plan exists.
- Use `gstack /design-review` after implementation on a live site.
- Use `gstack /review` or `gstack /ship` before PR merge if installed.

## Safety

- This bundle is metadata-only in v1.
- Do not vendor third-party source.
- Do not globally install skills on public computers.
- Do not write to `~/.claude`, `~/.codex`, `~/.gstack`, `~/.config`, `~/.npm`, or credential stores.
- Do not run automatic `npm install -g`.
- Do not automatically clone third-party repositories.
- Ask for explicit approval before creating reports, screenshots, telemetry, context files, or commits.
- Prefer Codex Cloud, GitHub Codespaces, or devcontainer for experiments.
