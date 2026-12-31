# test: a test suite for the tracer
Labels: type: test, area: tracer, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Automated tests that catch changes in tracer behavior, using your example programs.

## Why this matters
Tests let you change the tracer later (for example when adding languages) without fear.

## Steps
1. Create `tests/test_tracer.py`.
2. Write tests for each example program: number of `call` events, maximum stack depth, final output, and aliasing refs.
3. Write tests for failure cases: infinite loop, syntax error, runtime error.
4. Add a golden-file test: run `factorial.py`, compare with `examples/factorial.trace.json`. Explain in a comment why you chose to compare or not compare every field.
5. Run `pytest -q` and read any failing output slowly before changing code.

## Resources
- pytest getting started: https://docs.pytest.org/en/stable/getting-started.html
- pytest parametrize: https://docs.pytest.org/en/stable/how-to/parametrize.html
- Testing goals: https://docs.pytest.org/en/stable/explanation/goodpractices.html

## Done when
- [ ] At least one test for each example program and each failure case
- [ ] `pytest` passes locally

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
