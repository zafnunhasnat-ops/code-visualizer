# feat: tracer part 4, output, errors, limits and a command-line tool
Labels: type: feature, area: tracer, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Make the tracer safe and usable: capture printed output, record errors, stop runaway programs, and run from the terminal.

## Steps
1. Capture `print` output by temporarily replacing `sys.stdout` with an in-memory buffer. Store the output so far in each step.
2. If the user's code raises an error, record an `exception` step with the error type, message, and line, then finish the trace normally.
3. Add a step limit (choose a number, for example a couple of thousand). When reached, stop and set `truncated` to true.
4. Handle syntax errors separately: return a trace with no steps and an `error` field that has the message and line number.
5. Add a command-line entry point: `python -m tracer examples/factorial.py` prints the trace as JSON.
6. Update the schema document with the `error` and `truncated` fields.

## Resources
- argparse tutorial: https://docs.python.org/3/howto/argparse.html
- io.StringIO: https://docs.python.org/3/library/io.html#io.StringIO
- Python errors and exceptions: https://docs.python.org/3/tutorial/errors.html

## Done when
- [ ] `while True: pass` stops with `truncated` set to true
- [ ] A syntax error returns a clear error with a line number
- [ ] The command-line tool prints valid JSON

## Thinking tip
Always restore `sys.stdout` in a `finally` block. If you forget, your own prints will vanish.

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
