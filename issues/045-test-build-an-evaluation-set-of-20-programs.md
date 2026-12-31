# test: build an evaluation set of 20 programs
Labels: type: test, area: ai, priority: should-ship
Milestone: M2 AI Layer

## Goal
Twenty small programs with known correct facts, used to measure how good the explanations are.

## Steps
1. Create `evals/programs/` and write 20 programs covering loops, recursion, aliasing, list and dictionary changes, class instances, and errors.
2. For each program, create `evals/expected/<name>.json` with the final output and three or more 'key facts' (for example: variable `total` becomes 3 at line 4).
3. Make some programs tricky on purpose: shadowed variable names, mutation inside a function, default argument surprises.
4. Check each expected fact against the real tracer output, so your answer key is not guessed.
5. Document the format of the expected files in `evals/README.md`.

## Resources
- Anthropic, develop tests: https://docs.claude.com/en/docs/test-and-evaluate/develop-tests
- Python, mutable default argument pitfall: https://docs.python-guide.org/writing/gotchas/

## Done when
- [ ] 20 programs and 20 expected files exist
- [ ] Every expected fact was verified against the tracer

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
