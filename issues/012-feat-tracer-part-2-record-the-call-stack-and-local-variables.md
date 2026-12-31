# feat: tracer part 2, record the call stack and local variables
Labels: type: feature, area: tracer, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Each step also contains the full call stack, and each frame has its local variables.

## Steps
1. On each event, build the stack by walking from the current frame up through `frame.f_back`, keeping only frames from the user's code.
2. For each frame, record `function`, `line`, and a copy of its locals. Copy them, because Python changes them later and your steps must not change.
3. Record the `call` and `return` events too, so the stack grows and shrinks.
4. Remember that at a `return` event the return value is the `arg` passed to your trace function. Store it in the step.
5. Compare the output for `examples/factorial.py` against your hand-written `factorial.trace.json`. Fix differences in either place, and write down why.

## Resources
- Frame objects: https://docs.python.org/3/reference/datamodel.html#frame-objects
- Python copy module (shallow vs deep copy): https://docs.python.org/3/library/copy.html
- Your own notes from `docs/notes/`

## Done when
- [ ] The stack depth rises and falls correctly for recursion
- [ ] Changing a variable later does not change earlier steps
- [ ] The output matches your hand-written trace, or the differences are explained

## Thinking tip
If every step shows the same value, you stored a reference to the live locals instead of a copy.

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
