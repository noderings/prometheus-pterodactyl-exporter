# Local gate. `make check` runs what CI enforces: Ruff lint, Ruff format check and mypy --strict.
# There are no unit tests. Tools are pinned here and fetched by uvx (https://docs.astral.sh/uv/).
RUFF_VERSION := 0.17.6
MYPY_VERSION := 2.5.0
# Pinned Ruff: the repo venv first, then uvx, then whatever is on PATH.
RUFF := $(if $(wildcard .venv/bin/ruff),.venv/bin/ruff,$(if $(shell command -v uvx),uvx ruff@$(RUFF_VERSION),ruff))
MYPY := $(if $(wildcard .venv/bin/mypy),.venv/bin/mypy,$(if $(shell command -v uvx),uvx mypy@$(MYPY_VERSION),mypy))

.PHONY: check lint fmt hooks

check: lint ## lint, format check and types; changes no files

lint: ## Ruff rules, Ruff formatting and mypy --strict (settings in pyproject.toml)
	$(RUFF) check .
	$(RUFF) format --check .
	$(MYPY)

fmt: ## apply Ruff's safe fixes and reformat
	$(RUFF) check --fix .
	$(RUFF) format .

hooks: ## run the lint before every git push
	git config core.hooksPath .githooks
