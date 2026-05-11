# Future Kubernetes platform notes

This document is future work only. `agent-toolkit` v1 does not implement Kubernetes, Argo CD, or pod management.

## Not included in v1

v1 does not include:

- Kubernetes manifests.
- Argo CD applications.
- k3s setup scripts.
- kubectl wrappers.
- pod editing workflows.
- VS Code Kubernetes extension automation.
- Cluster, namespace, or context management.

## Possible future extension areas

Future versions may explore:

- Docker Compose shared runtime helpers.
- k3s personal platform experiments.
- Argo CD GitOps workflows.
- VS Code Kubernetes extension workflows.
- kubectl context safety checks.
- Pod logs, port-forward, and health-check helpers.

Any future implementation must keep the public-computer safety model intact and avoid persisting secrets or cluster credentials in the toolkit repository.

## Development workflow guidance

Editing files inside running pods should not be the default development workflow. It is hard to review, hard to reproduce, and easy to lose.

Prefer a Git-based deployment flow:

1. Edit the repository.
2. Build an image.
3. Push the image.
4. Deploy through GitOps.

This keeps changes reviewable, reproducible, and auditable.
