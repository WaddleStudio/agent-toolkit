# Python uv enforcement

`uv` is the hard default for Python project workflows managed by this toolkit. It is not merely preferred.

## Allowed commands

Use these commands by default:

```bash
uv sync
uv run python path/to/script.py
uv run pytest
uv add <package>
uv remove <package>
uv run uvicorn app.main:app --reload
```

## Forbidden commands by default

The following commands are forbidden by default for project workflows:

```bash
pip install -r requirements.txt
pip install <package>
python -m venv
source .venv/bin/activate
.venv\Scripts\Activate.ps1
python script.py
pytest
```

Direct `pip`, manual `venv`, direct `pytest`, and direct `python` commands are forbidden by default because they bypass the standardized project environment.

## Legacy exception format

Legacy exceptions are allowed only when the target repository documents them in `AGENTS.md` or `CLAUDE.md`.

Each exception must include:

- reason
- scope
- migration plan

## Sample AGENTS.md exception block

```markdown
### Legacy Python tooling exception

- Reason: The repository is pinned to an internal build image that has not yet been migrated to uv.
- Scope: CI job `legacy-tests` and scripts under `tools/legacy/` only.
- Migration plan: Add `pyproject.toml`, validate `uv sync`, update CI to `uv run pytest`, and remove this exception after the next release.
```

## Agent behavior

Agents should refuse or question direct `pip`, `venv`, `python`, and `pytest` project workflow commands unless a documented exception applies. If a user requests a forbidden command, explain the `uv` equivalent and use the `uv` command instead when possible.
