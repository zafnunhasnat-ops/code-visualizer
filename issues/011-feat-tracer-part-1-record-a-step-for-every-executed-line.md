# feat: tracer part 1, record a step for every executed line
Labels: type: feature, area: tracer, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Run a Python file and record one step for each line that executes, with just the line number and event.

## Before you start
Finish the notes on `sys.settrace`, and the schema issue.

## Steps
1. Create `tracer/tracer.py`.
2. Write a function `trace_source(code: str) -> dict` that compiles the code and runs it with a trace function installed through `sys.settrace`.
3. Only record events from the user's code. Give the compiled code a fake file name such as `<user>` and ignore frames from other files.
4. Record steps for the `line` event first. Each step has `line` and `event`.
5. Always turn the trace function off in a `finally` block so a crash never leaves tracing on.
6. Return a dictionary shaped like your schema's top level, with `steps` filled in.
7. Try it on `examples/loop_sum.py` and print the result with `json.dumps(..., indent=2)`.

## Resources
- sys.settrace: https://docs.python.org/3/library/sys.html#sys.settrace
- compile() and exec(): https://docs.python.org/3/library/functions.html#compile
- Python json module: https://docs.python.org/3/library/json.html

## Done when
- [ ] The output for `loop_sum.py` has one step per executed line, in the right order
- [ ] Tracer code itself never appears in the steps
- [ ] Tracing is always turned off after the run

## Thinking tip
Print as you go. Seeing the raw events teaches you more than reading about them.

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
