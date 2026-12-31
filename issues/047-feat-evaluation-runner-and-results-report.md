# feat: evaluation runner and results report
Labels: type: feature, area: ai, priority: should-ship
Milestone: M2 AI Layer

## Goal
One command runs every evaluation program through the tracer and the explain endpoint and writes a results table.

## Before you start
Finish the pandas and evaluation issues and the 20-program set.

## Steps
1. Create `evals/run_evals.py`. For each program, run the tracer, call the explain code, and check that each key fact appears in the explanation or the facts-used list.
2. Use a simple, fair check first (for example, looks for the variable name and the value) and write down its weaknesses in `evals/README.md`.
3. Collect results in a pandas table and write `evals/results.md` with the pass rate overall and per category.
4. Run the whole set at least twice and note whether results changed between runs.
5. Add the pass rate to the README, with the model name and what the check does and does not prove.
6. Use the results: pick one failing category, change the prompt, re-run, and record before and after.

## Resources
- pandas: https://pandas.pydata.org/docs/user_guide/10min.html
- Hamel Husain on evals: https://hamel.dev/blog/posts/evals/
- pytest parametrize (if you reuse tests): https://docs.pytest.org/en/stable/how-to/parametrize.html

## Done when
- [ ] `python evals/run_evals.py` prints a pass rate and writes `evals/results.md`
- [ ] The README states the pass rate, the model, and the limits of the check
- [ ] You recorded one before-and-after prompt improvement

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
