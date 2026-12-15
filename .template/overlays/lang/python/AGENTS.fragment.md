### Python

- Run Python only through uv: `uv run python ...`, `uv run pytest tests/test_example.py -k name`.
- Add deps with `uv add pkg` (dev: `uv add --dev pkg`); never edit `uv.lock` by hand.
- Lint/format: ruff. Types: ty (`uv run ty check`). Config lives in `pyproject.toml`.
