# Generic tool routing: ai-dev-productivity

This adapter provides tool-neutral routing for optional `superpowers`, `ui-ux-pro-max`, and `gstack` integration.

## Decision table

| Situation | Preferred skill | Timing |
| --- | --- | --- |
| Non-trivial engineering task | `superpowers` | Before implementation |
| Systematic debugging | `superpowers` | Before changing code |
| TDD workflow | `superpowers` | Before tests and implementation |
| Refactoring | `superpowers` | Before plan and edits |
| Plan-first workflow | `superpowers` | At task start |
| Design system needed | `ui-ux-pro-max` | Before frontend implementation |
| Landing page needed | `ui-ux-pro-max` | Before frontend implementation |
| Dashboard needed | `ui-ux-pro-max` | Before frontend implementation |
| Mobile UI needed | `ui-ux-pro-max` | Before frontend implementation |
| Visual direction needed | `ui-ux-pro-max` | Before frontend implementation |
| UI plan exists | `gstack /plan-design-review` | Before frontend implementation |
| Live site available after implementation | `gstack /design-review` | After implementation |
| PR nearing merge | `gstack /review` or `gstack /ship` | Before merge |

## Missing tool behavior

If the preferred skill is not installed:

1. Do not install it automatically.
2. Explain that the tool is unavailable.
3. Continue with text-only manual routing.
4. Offer manual install guidance only for trusted personal machines.

## Safety baseline

- Metadata-only in v1.
- No vendored third-party source.
- No global installation on public computers.
- No writes to `~/.claude`, `~/.codex`, `~/.gstack`, `~/.config`, `~/.npm`, or credential stores.
- No automatic `npm install -g`.
- No automatic clone of third-party repositories.
- Reports, screenshots, telemetry, context files, and commits require explicit approval.
- Prefer Codex Cloud, GitHub Codespaces, or devcontainer for experiments.
