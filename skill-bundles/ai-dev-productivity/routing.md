# ai-dev-productivity routing

This routing file defines when to use `superpowers`, `ui-ux-pro-max`, and `gstack` when they are available in the current environment.

## Global routing principles

- Do not assume any third-party skill is installed.
- Do not auto-install missing skills.
- Prefer the project's local `AGENTS.md`, `CLAUDE.md`, and handoff docs over generic assumptions.
- Ask for explicit approval before workflows create reports, screenshots, telemetry, context files, or commits.
- On public computers, prefer Codex Cloud, GitHub Codespaces, or devcontainer for experiments.

## Engineering routing

Use `superpowers` for:

- Non-trivial engineering tasks.
- Systematic debugging.
- Test-driven development.
- Refactoring.
- Plan-first workflow.
- Multi-step implementation plans that need reviewable checkpoints.

If `superpowers` is unavailable, follow the same plan-first discipline manually.

## UI/UX routing before implementation

Use `ui-ux-pro-max` before frontend implementation when any of these are needed:

- Design system.
- Landing page.
- Dashboard.
- Mobile UI.
- Visual direction.
- Accessibility or responsive-layout reasoning.
- UI copy / information hierarchy guidance.

The expected output is a frontend-ready plan, not automatic implementation without review.

## gstack routing before frontend implementation

When a UI plan exists and `gstack` is installed, run:

```text
/plan-design-review
```

Use it before frontend implementation to review the plan, catch product/design issues, and improve the implementation approach.

## gstack routing after implementation

After frontend implementation is available on a live site and `gstack` is installed, run:

```text
/design-review
```

Use this for post-implementation visual and UX review. Any screenshots or reports require explicit approval before creation.

## Pre-merge routing

Before PR merge, if `gstack` is installed, use one or both of:

```text
/review
/ship
```

Use `/review` for code/product review and `/ship` for final shipping readiness. Any workflow that creates commits requires explicit approval.

## Fallback routing

If a skill is missing:

1. Do not install it automatically.
2. State that it is unavailable.
3. Continue with the documented policy manually.
4. Offer the manual install plan only if the user is on a trusted personal machine.
