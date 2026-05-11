# agent-toolkit

`agent-toolkit` 是一套可重複使用的 AI coding agent workflow toolkit，用來安全管理 Codex、Claude Code、GitHub Codespaces、public computers、disposable local workspaces，以及未來可能擴充的 multi-project side-project workflows。

這個 repository 的目標是讓你在不同電腦或 disposable environments 之間切換時，能快速、安全、可預期地啟動 AI coding agent 工作流程；同時避免把它變成 application runtime platform。

## 這個 repository 是什麼

- 一組 safety-first 的操作規範，適用於 Codex、Claude Code 與類似 AI coding agents。
- 一小組 dry-run-first scripts，用於安全啟動 local agent session，以及清理 disposable workspace。
- 可複用到 downstream projects 的 `AGENTS.md`、`CLAUDE.md` 與 project handoff templates。
- 用來記錄 hard tooling rules 的地方，特別是 Python `uv` enforcement。
- 一份可攜式 reference，協助你在 public computers、browser-based environments、Codespaces 與 temporary machines 上工作。

## 這個 repository 不是什麼

- 不是 secrets manager。
- 不是 production deployment system。
- 不是 global machine bootstrapper。
- 不是用來保存 tokens、credentials、cookies、browser profiles 或 agent state 的地方。

## Quick start：Codex Cloud

Codex Cloud 是 public computers 或 untrusted computers 上的首選 workflow，因為它可以避免在本機 clone private code，也能降低 local credential storage 的風險。

1. 建立或選擇一個 GitHub repository。
2. 要求 Codex Cloud 在 branch 上完成修改並開 pull request。
3. 在 GitHub review PR。
4. 只有在確認 files、tests 與 safety-sensitive changes 後才 merge。
5. 除非沒有更安全的選項，否則避免在 public computer 上 clone private code。

建議 task prompt：

```text
Use the repository instructions. Work only inside this repo. Do not access secrets or home directories. Make the requested change, run safe checks, commit, and open a PR.
```

完整流程請參考 [`docs/CODEX_CLOUD_WORKFLOW.md`](docs/CODEX_CLOUD_WORKFLOW.md)。

## Quick start：local disposable workspace

只有在 browser-based workflow 或 cloud workflow 不足以完成工作時，才使用 local agent workflow。

```bash
mkdir -p /tmp/agent-workspace
cd /tmp/agent-workspace
# Clone only the repository you intend to work on.
# Do not place secrets, tokens, or persistent credentials here.
/path/to/agent-toolkit/scripts/codex-safe.sh
```

離開該電腦前，先執行 dry-run cleanup：

```bash
/path/to/agent-toolkit/scripts/cleanup-public-pc.sh --workspace /tmp/agent-workspace
```

確認 dry-run output 無誤後，才明確使用 `--apply` 執行清理：

```bash
/path/to/agent-toolkit/scripts/cleanup-public-pc.sh --workspace /tmp/agent-workspace --apply
```

## Safety model

這個 toolkit 假設 public 或 shared computers 可能是不可信任的環境。因此 v1 採用保守的 safety defaults：

- 優先使用 Codex Cloud、GitHub Codespaces、devcontainers 或 disposable local workspaces。
- 不要在此 repository 內保存 secrets、API keys、tokens、cookies 或 credential material。
- 不要修改 global Git credential helpers 或 shell startup files。
- 不要 approve 會觸碰 home directories、SSH credentials、cloud credentials、browser profiles、Desktop、Downloads 或 credential stores 的 agent commands。
- 除非使用者明確要求，所有工作都應維持在 repository boundary 內。
- Scripts 預設採用 dry-run 或 warning-only behavior。

Public-computer workflow 請參考 [`docs/PUBLIC_PC_SAFETY.md`](docs/PUBLIC_PC_SAFETY.md)。

## Python `uv` enforcement summary

由此 toolkit 管理的 Python projects 必須將 `uv` 視為 hard default，而不是 preference。

預設允許的 commands：

```bash
uv sync
uv run python path/to/script.py
uv run pytest
uv add <package>
uv remove <package>
uv run uvicorn app.main:app --reload
```

Project workflows 預設禁止：

- `pip install -r requirements.txt`
- `pip install <package>`
- `python -m venv`
- virtualenv activation commands
- direct `python script.py`
- direct `pytest`

Legacy exceptions 必須在 target repository 中明確記錄 reason、scope 與 migration plan。詳見 [`docs/UV_ENFORCEMENT.md`](docs/UV_ENFORCEMENT.md)。

## Repository layout

```text
scripts/                   Safe dry-run workflow scripts
templates/                 Reusable downstream AGENTS.md, CLAUDE.md, and handoff templates
docs/                      Workflow, safety, Codex Cloud, uv, and future platform notes
skills.lock.example        Metadata-only skill registry example
tooling-rules.example.yaml Example hard tooling rules
docs/THIRD_PARTY_SKILLS.md Third-party skills setup notes
docs/SKILLS_STRATEGY.md Skill bundle strategy
docs/SKILL_PORTABILITY.md Skill portability policy
skill-bundles/ai-dev-productivity/ Workspace-local integrated skill bundle
```

## Third-party skills 與 integrated skill bundle

本 toolkit 使用 [`skill-bundles/ai-dev-productivity/`](skill-bundles/ai-dev-productivity/) 作為 `superpowers`、`ui-ux-pro-max` 與 `gstack` 的建議整合點。這個 bundle 只在 policy、routing、adapter 層整合三個工具；v1 不 clone、不 vendor、不 install，也不 auto-bootstrap third-party skill repositories。

Bundle routing summary：

- `superpowers`：non-trivial engineering tasks、systematic debugging、TDD、refactoring、plan-first workflow。
- `ui-ux-pro-max`：frontend implementation 前需要 design system、landing page、dashboard、mobile UI 或 visual direction 時使用。
- `gstack /plan-design-review`：已有 UI plan 且準備 frontend implementation 前使用。
- `gstack /design-review`：implementation 後有 live site 時使用。
- `gstack /review` 或 `gstack /ship`：PR merge 前、且已安裝 gstack 時使用。

```bash
scripts/skills-doctor.sh
scripts/skills-plan.sh --tool all
```

Public computers 上仍禁止 global install、automatic `npm install -g`、automatic third-party clone，以及寫入 `~/.claude`、`~/.codex`、`~/.gstack`、`~/.config`、`~/.npm` 或 credential stores。詳見 [`docs/SKILLS_STRATEGY.md`](docs/SKILLS_STRATEGY.md)、[`docs/SKILL_PORTABILITY.md`](docs/SKILL_PORTABILITY.md) 與 [`docs/THIRD_PARTY_SKILLS.md`](docs/THIRD_PARTY_SKILLS.md)。

## Future extension points only

以下項目只作為 future work 記錄，v1 不會實作：

- Multi-project side-project workspace orchestration。
- Docker Compose shared runtime helpers。
- 更完整的 downstream template synchronization。
- 更完整的 per-project skill policy validation。

v1 仍聚焦在 AI coding agent workflow、安全規範、公用電腦使用情境、disposable workspaces、uv enforcement，以及 optional third-party skills 文件化。
