# Public PC safety

Public and shared computers should be treated as untrusted. This includes library computers, borrowed laptops, hotel business-center machines, lab machines, and temporary workstations.

## Recommended workflow order

1. Codex Cloud
2. GitHub Codespaces
3. Devcontainer
4. Local disposable workspace

Use the first option that can complete the task safely.

## Recommended workflow

- Prefer Codex Cloud or browser-based workflows.
- If local work is required, use a disposable workspace.
- Do not store secrets locally.
- Do not use global installs.
- Do not approve commands touching home or credential directories.
- Clean the workspace after use.

## Risk model

A public computer may be untrusted because:

- Browser sessions may persist after logout or be recoverable by the next user.
- Shell history may persist.
- Credentials, tokens, cookies, or copied secrets may leak.
- Local malware or monitoring software may observe files and commands.
- Temporary files and caches may remain after normal application exit.
- Git credential helpers may persist authentication state.

## Local disposable workspace rules

If a local workflow is unavoidable:

1. Create a dedicated workspace for the session.
2. Clone only repositories needed for the task.
3. Do not place API keys, tokens, cookies, SSH keys, or cloud credentials in the workspace.
4. Do not configure global Git credential helpers.
5. Do not perform global package installs.
6. Use safe agent launch settings such as `workspace-write` sandboxing and approval prompts.
7. Dry-run cleanup before deleting anything.
8. Apply cleanup only after confirming the target workspace.

## Commands that should not be approved

Do not approve commands that touch:

- `$HOME`
- `~/.ssh`
- `~/.aws`
- `~/.config`
- `~/.claude`
- `~/.codex`
- browser profiles
- Desktop
- Downloads
- credential stores

Also reject `sudo`, `curl | bash`, global package installs, and Git credential-helper changes unless an explicitly trusted environment and task require them.

## Sandboxing limitation

Local sandboxing is not a substitute for OS-level or container-level isolation. A local agent sandbox can reduce accidental file access, but it does not make an untrusted public computer trustworthy.
