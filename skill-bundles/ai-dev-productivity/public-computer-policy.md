# Public computer policy for ai-dev-productivity

This bundle is metadata-only in v1 and is safe to keep in the repository because it does not include third-party source code or install scripts.

## Forbidden by default

On public or shared computers, do not:

- Globally install `superpowers`, `gstack`, `ui-ux-pro-max`, or related CLIs.
- Write to `~/.claude`, `~/.codex`, `~/.gstack`, `~/.config`, `~/.npm`, or credential stores.
- Run automatic `npm install -g`.
- Clone third-party skill repositories automatically.
- Import browser cookies.
- Use personal browser profiles.
- Persist reports, screenshots, telemetry, context files, or commits without explicit approval.

## Preferred experiment environments

Prefer these environments for experimentation:

1. Codex Cloud.
2. GitHub Codespaces.
3. Devcontainer.
4. Disposable local workspace only when the above options are insufficient.

## Approval rules

Explicit approval is required before any workflow creates:

- Reports.
- Screenshots.
- Telemetry.
- Context files.
- Commits.

If approval is not granted, continue with text-only guidance and avoid persistent artifacts.
