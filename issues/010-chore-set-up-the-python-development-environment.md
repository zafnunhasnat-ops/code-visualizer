# chore: set up the Python development environment
Labels: type: chore, area: infra, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
A clean, repeatable Python setup with a linter and a test runner, so every later issue starts from the same place.

## Concepts you will meet
- Virtual environments isolate your project's packages
- A linter finds mistakes without running code

## Steps
1. From the repo root, create and activate the virtual environment if you have not already: `python3 -m venv .venv` then `source .venv/bin/activate`.
2. Create `requirements-dev.txt` containing `pytest` and `ruff`. Install with `python -m pip install -r requirements-dev.txt`.
3. Create `tracer/__init__.py` (empty) and `tests/__init__.py` (empty).
4. Add a file `pyproject.toml` with a minimal `[tool.ruff]` section and a `[tool.pytest.ini_options]` section whose `testpaths` is `tests`.
5. Run `ruff check .` and `pytest`. Both must pass (an empty test suite should be replaced by one tiny smoke test).
6. Add a short 'Python setup' section to the README.

## Resources
- Python venv tutorial: https://docs.python.org/3/tutorial/venv.html
- Ruff documentation: https://docs.astral.sh/ruff/
- pytest good practices: https://docs.pytest.org/en/stable/explanation/goodpractices.html

## Done when
- [ ] `ruff check .` and `pytest` both pass
- [ ] A new contributor could set up Python by following the README

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
