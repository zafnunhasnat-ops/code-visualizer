# feat: design the trace JSON schema, version 0.1
Labels: type: feature, area: tracer, priority: must-ship
Milestone: M0 Foundations

## Goal
Write a precise document describing the JSON that the tracer produces and the player reads. Make it language-neutral from the start.

## Why this matters
The tracer and the player can be built separately because of this contract. Time spent here prevents rewrites later.

## Before you start
Finish the notes on how visualizers work, on references, and on JSON.

## Steps
1. Re-read your notes on how visualizers work and on references. Use their open questions as your checklist.
2. Create `docs/trace-schema.md`.
3. Define the top level: `{ "schemaVersion": "0.1", "language": "python", "code": "...", "steps": [...], "truncated": false }`.
4. Define one step. Write one sentence of purpose for each field: `line` (the line about to run), `event` (`line`, `call`, `return`, or `exception`), `stack` (the call stack), `heap` (objects that live outside the stack), `stdout` (all output so far).
5. Define one stack frame: `function`, `line`, and `locals`.
6. Define references. Example: a local variable holds `{"ref": 7}` and `heap["7"]` is described once. Include an example of two variables pointing at the same list.
7. Define how simple values (numbers, text, true/false, none) are written. Use plain words such as `function` and `ref` instead of Python-only names, so other languages can fit later.
8. Add a section called **Not in version 0.1** listing what you left out on purpose.
9. Include one complete example and save it as `examples/hello.trace.json`.

## Resources
- JSON Schema, getting started: https://json-schema.org/learn/getting-started-step-by-step
- Pydantic models, used later to validate traces: https://docs.pydantic.dev/latest/concepts/models/
- JSONLint, to check your example: https://jsonlint.com

## Done when
- [ ] Every field has a one-sentence purpose
- [ ] The document has the top level, step, frame, reference rule, and one full example
- [ ] `examples/hello.trace.json` is valid JSON

## Thinking tip
Test every field with: does the player need this to draw step N? If not, leave it out.

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
