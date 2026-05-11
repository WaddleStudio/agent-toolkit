# Skill portability

Skill portability means downstream projects can share one routing policy without requiring every computer or agent harness to install the same third-party skills.

`skill-bundles/ai-dev-productivity/` is the portability layer for this repository.

## Portability rules

- Treat third-party skills as optional capabilities.
- Keep upstream source out of this repository.
- Keep installation manual and environment-specific.
- Copy only policy snippets into downstream projects.
- Do not persist harness-specific state in this repository.
- Do not write to `~/.claude`, `~/.codex`, `~/.gstack`, `~/.config`, `~/.npm`, or credential stores from toolkit scripts.

## Adapter approach

The bundle provides adapters for common instruction surfaces:

- Claude Code: `skill-bundles/ai-dev-productivity/adapters/claude/CLAUDE_SNIPPET.md`
- Codex / AGENTS.md: `skill-bundles/ai-dev-productivity/adapters/codex/AGENTS_SNIPPET.md`
- Generic agents: `skill-bundles/ai-dev-productivity/adapters/generic/TOOL_ROUTING.md`

Downstream projects can copy the relevant snippet and then customize project-local details.

## Missing skills

If a skill is missing in the current environment:

1. Do not auto-install it.
2. State that it is unavailable.
3. Follow the bundle routing manually.
4. Offer manual installation guidance only on trusted personal machines.

## Public-computer portability

Public computers should use the bundle as documentation only. Prefer Codex Cloud, GitHub Codespaces, or devcontainer for experiments. Do not perform global installs, clone third-party skill repositories, import cookies, use personal browser profiles, or create persistent reports/screenshots/context files without explicit approval.
