# prometheus-pterodactyl-exporter

Prometheus exporter for a Pterodactyl panel: one standard-library Python file, `ptero_exporter.py`.

## Commands

- Full check (Ruff lint, format check, mypy --strict), changes no files: `make check`
- Lint only: `make lint` (the same three commands; there are no unit tests)
- One tool: `uvx ruff@0.17.6 check ptero_exporter.py` or `uvx mypy@2.5.0`
- Fix and format: `make fmt`
- `make hooks` turns on the pre-push hook that runs `make lint`.

CI (`.github/workflows/ci.yml`) runs `make check`. Tool versions are pinned in the `Makefile`;
settings are in `pyproject.toml`. Nothing here is generated code.

## Conventions

- Standard library only: the Docker image copies just `ptero_exporter.py`, so a third-party
  import breaks it. Python 3.9 syntax (Ruff `target-version = "py39"`).
- Every function is fully annotated; mypy runs in strict mode.
- Ruff: line length 120, rules E, F, W, I, B, UP, SIM, RUF.
- Metric names (prefix `ptero_`) and labels are listed in the README. Renaming or removing one
  breaks users' dashboards and alerts: add, do not rename, and update the README table.
- Never print API keys or put them in metric labels.

## Rules

- Never silence a check (nolint, eslint-disable, noqa, type: ignore, `as any`, rubocop:disable)
  to get green. Fix the cause. A suppression needs the specific rule name and a reason.
- Unused `# noqa` comments fail the lint (RUF100); unused `# type: ignore` comments fail mypy.
