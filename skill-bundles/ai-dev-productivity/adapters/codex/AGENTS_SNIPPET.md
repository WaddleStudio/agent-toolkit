# Codex / AGENTS.md snippet: ai-dev-productivity bundle

Use this snippet in downstream `AGENTS.md` files when the project adopts `skill-bundles/ai-dev-productivity` as its optional skill routing policy.

## Optional skill routing

Agents must not assume `superpowers`, `ui-ux-pro-max`, or `gstack` are installed, and must not auto-install them.

Routing defaults:

- `superpowers`: non-trivial engineering tasks, systematic debugging, TDD, refactoring, and plan-first workflow.
- `ui-ux-pro-max`: before frontend implementation when a design system, landing page, dashboard, mobile UI, or visual direction is needed.
- `gstack /plan-design-review`: before frontend implementation when a UI plan exists.
- `gstack /design-review`: after implementation on a live site.
- `gstack /review` or `gstack /ship`: before PR merge if installed.

## Safety rules

- Metadata-only in v1.
- No vendored third-party source.
- No global installation on public computers.
- No writes to `~/.claude`, `~/.codex`, `~/.gstack`, `~/.config`, `~/.npm`, or credential stores.
- No automatic `npm install -g`.
- No automatic clone of third-party repositories.
- Any workflow creating reports, screenshots, telemetry, context files, or commits requires explicit approval.
- Prefer Codex Cloud, GitHub Codespaces, or devcontainer for experiments.
