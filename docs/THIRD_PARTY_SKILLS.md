# Third-party skills setup

本文件整理 `agent-toolkit` v1 支援追蹤的 third-party skills：

- `superpowers` — <https://github.com/obra/superpowers>
- `ui-ux-pro-max` — <https://github.com/nextlevelbuilder/ui-ux-pro-max-skill>
- `gstack` — <https://github.com/garrytan/gstack>

> Safety default: 本 toolkit 只準備 installation plan、usage guidance、environment checks 與 downstream template snippets。預設不會安裝、不會 clone third-party repositories、不會寫入 `$HOME`，也不會修改 global agent state。若要真的安裝，請在 trusted personal machine 上依照 upstream instructions 手動執行。


## Recommended integration point

Use `skill-bundles/ai-dev-productivity/` as the recommended workspace-local integration point for these three tools. The bundle defines policy, routing, adapters, install-impact metadata, and public-computer rules without cloning, vendoring, installing, or auto-bootstrapping upstream repositories.

## Public computer policy

Public/shared computer workflow 預設不要安裝這三個工具：

- 不要 global install。
- 不要寫入 `~/.claude`、`~/.codex`、`~/.config`、browser profiles 或 credential stores。
- 不要匯入 browser cookies。
- 不要使用含 login state 的 Chrome profile。
- 優先使用 Codex Cloud、Claude browser workflow、GitHub Codespaces 或 devcontainer。

## Environment checklist

可使用 toolkit 內的 dry-run checker 檢查本機是否具備常見 prerequisites：

```bash
scripts/skills-doctor.sh
scripts/skills-plan.sh --tool all
```

`skills-doctor.sh` 只讀取 PATH、列印檢查結果；`skills-plan.sh` 只列印 manual installation / usage commands。兩者都不安裝任何工具。

| Tool | 常見用途 | 需要的 environment tools |
| --- | --- | --- |
| `superpowers` | Agentic software development methodology / skills framework | 目標 agent host：Claude Code、Codex CLI/App、Gemini CLI、OpenCode、Cursor、Factory Droid 或 GitHub Copilot CLI |
| `ui-ux-pro-max` | UI/UX design intelligence skill | Node.js、npm、Python 3.x；依安裝目標可能需要 Claude Code、Codex CLI、Cursor、Windsurf 等 |
| `gstack` | Claude Code / Codex workflow stack with browser QA | Git、Bun v1.0+、Claude Code 或 Codex CLI；Windows 需要 Node.js；browser/QA workflows 使用 Playwright Chromium / GStack Browser |

## superpowers

### Purpose

`superpowers` 是 coding agents 的 software development methodology 與 composable skills system。其 basic workflow 包含 brainstorming、using git worktrees、writing plans、subagent-driven development / executing plans、TDD、code review 與 finishing a development branch。

### Installation options

依 upstream README，installation 會依 agent harness 而不同；若同時使用多個 harness，需要分別安裝。

Claude Code official marketplace：

```text
/plugin install superpowers@claude-plugins-official
```

Claude Code Superpowers marketplace：

```text
/plugin marketplace add obra/superpowers-marketplace
/plugin install superpowers@superpowers-marketplace
```

Codex CLI / Codex App：

```text
/plugins
# search: superpowers
# select: Install Plugin
```

其他 upstream documented options 包含 Factory Droid、Gemini CLI、OpenCode、Cursor 與 GitHub Copilot CLI。請以 upstream README 為準。

### Usage

安裝後通常由 skill trigger 自動啟用。建議 downstream `AGENTS.md` / `CLAUDE.md` 記錄：

```markdown
## superpowers

If superpowers is installed in this environment, use its planning, TDD, review, and finishing-branch workflows for non-trivial coding tasks. Do not assume it is installed, and do not auto-install it.
```

## ui-ux-pro-max

### Purpose

`ui-ux-pro-max` 提供 professional UI/UX design intelligence，支援 design system generation、industry-specific reasoning rules、UI styles、color palettes、font pairings、UX guidelines 與多種 stack-specific guidance。

### Installation options

Claude Code marketplace：

```text
/plugin marketplace add nextlevelbuilder/ui-ux-pro-max-skill
/plugin install ui-ux-pro-max@ui-ux-pro-max-skill
```

CLI install，適合 trusted personal machine：

```bash
npm install -g uipro-cli
cd /path/to/your/project
uipro init --ai claude
uipro init --ai codex
```

Upstream CLI 也支援 Cursor、Windsurf、Antigravity、GitHub Copilot、Kiro、Qoder、Roo Code、Gemini、Trae、OpenCode、Continue、CodeBuddy、Droid、KiloCode、Warp、Augment 與 `--ai all`。Public computer workflow 不建議使用 `--global`。

### Environment tools

- Node.js / npm：用於 `npm install -g uipro-cli`。
- Python 3.x：upstream search script 需要 Python 3.x。
- 目標 AI assistant host：例如 Claude Code、Codex CLI、Cursor、Gemini CLI 等。

### Usage

Skill mode 通常會在 UI/UX requests 時自動啟用，例如：

```text
Build a landing page for my SaaS product
Create a dashboard for healthcare analytics
Design a portfolio website with dark mode
```

Workflow mode 支援 slash command 的 hosts 可使用：

```text
/ui-ux-pro-max Build a landing page for my SaaS product
```

Advanced design-system search 通常會使用 skill 安裝後的 Python script；請避免在 public computers 上將產物寫到 global skill directories。

## gstack

### Purpose

`gstack` 是 Garry Tan 的 Claude Code / compatible agents workflow stack。它提供 slash-command specialists，例如 `/office-hours`、`/plan-ceo-review`、`/plan-eng-review`、`/review`、`/qa`、`/ship`、`/browse`、`/open-gstack-browser`、`/cso`、`/autoplan` 等。

### Required environment tools

- Git。
- Bun v1.0+。
- Claude Code 或 Codex CLI / supported agent host。
- Windows：Node.js 也需要，因為 upstream notes 指出 Windows browser flow 需 Node.js fallback。
- Browser QA：gstack 會使用 Playwright Chromium / GStack Browser；不要在 public computers 匯入 cookies 或使用 personal browser profile。

### Manual installation options

Claude Code global install（trusted personal machine only）：

```bash
git clone --single-branch --depth 1 https://github.com/garrytan/gstack.git ~/.claude/skills/gstack
cd ~/.claude/skills/gstack
./setup
```

Codex host install（trusted personal machine only，依 upstream `--host codex` model）：

```bash
git clone --single-branch --depth 1 https://github.com/garrytan/gstack.git ~/gstack
cd ~/gstack
./setup --host codex
```

Team mode 會修改 repository files 並 commit；只應在 target repo 明確同意後使用：

```bash
(cd ~/.claude/skills/gstack && ./setup --team) && ~/.claude/skills/gstack/bin/gstack-team-init required
```

### Usage

常見 starting flow：

```text
/office-hours
/plan-ceo-review
/plan-eng-review
/review
/qa https://staging.example.com
/ship
```

Browser usage：

```text
/browse https://example.com
/open-gstack-browser
/qa https://staging.example.com
```

### Default browser policy: Chrome

For this toolkit, downstream gstack guidance MUST default browser-related usage to Chrome terminology and Chrome-compatible flows:

```markdown
## gstack browser policy

Use gstack `/browse`, `/open-gstack-browser`, `/qa`, and `/setup-browser-cookies` with Chrome as the default browser target. Do not use Arc, Brave, Edge, Firefox, Safari, or system credential/browser-profile locations unless the user explicitly requests it for the current task.

On public computers, do not import cookies and do not connect to a personal Chrome profile.
```

Important nuance: upstream gstack's visible browser is GStack Browser, a Playwright-managed Chromium, not the user's everyday Chrome. In this toolkit, “default Chrome” means agent instructions should prefer Chrome/Chromium-compatible browser assumptions and should not silently choose Arc/Brave/Edge/Safari or personal browser profiles.

## Recommended downstream snippets

Add this to a target repo `CLAUDE.md` only after the project intentionally adopts these tools:

```markdown
## Optional third-party skills

superpowers, ui-ux-pro-max, and gstack may be available in some environments. Do not assume they are installed and do not auto-install them.

- Use superpowers for planning, TDD, review, and finishing-branch workflows when available.
- Use ui-ux-pro-max for UI/UX design generation, review, and design-system reasoning when available.
- Use gstack for product planning, engineering/design review, browser QA, security review, and shipping workflows when available.
- For gstack browser workflows, default to Chrome / Chromium-compatible behavior. Do not import cookies or access personal browser profiles on public computers.
```

## Upstream references

- superpowers README: <https://github.com/obra/superpowers>
- ui-ux-pro-max README: <https://github.com/nextlevelbuilder/ui-ux-pro-max-skill>
- gstack README: <https://github.com/garrytan/gstack>
- gstack browser reference: <https://github.com/garrytan/gstack/blob/main/BROWSER.md>
