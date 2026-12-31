# feat: hand-write a trace for the factorial program
Labels: type: feature, area: tracer, priority: must-ship
Milestone: M0 Foundations

## Goal
Write a complete trace by hand, following your schema, to prove the design works before any tracer code exists.

## Why this matters
If the trace is painful to write by hand, it will be painful to consume. Fixing the design now is cheap.

## Steps
1. Open `examples/factorial.py`. Make sure it calls `factorial(3)` and prints the result.
2. On paper, list every step: each line about to run, each call, each return.
3. For every step write the stack with each frame's locals, and the output so far.
4. Put it in `examples/factorial.trace.json`, following `docs/trace-schema.md`.
5. Paste it into a JSON checker. Fix any syntax errors.
6. Check that the stack grows to its deepest point and then shrinks as returns happen.
7. Every time the schema was awkward or missing something, update `docs/trace-schema.md` in the same pull request.

## Resources
- JSONLint: https://jsonlint.com
- Python Tutor, to compare your steps: https://pythontutor.com
- Python tutorial, recursion and functions: https://docs.python.org/3/tutorial/controlflow.html#defining-functions

## Done when
- [ ] `examples/factorial.trace.json` is valid JSON and follows the schema
- [ ] The stack depth rises and falls as expected
- [ ] The schema document and the example agree

## Thinking tip
The places where this is hard are the gaps in your schema. Write them down.

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
