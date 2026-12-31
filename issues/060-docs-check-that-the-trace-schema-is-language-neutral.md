# docs: check that the trace schema is language-neutral
Labels: type: docs, area: tracer, priority: additional-feature
Milestone: M4 Additional Features

## Goal
Confirm no field in the trace schema only makes sense for Python.

> **Additional feature.** Only start this after the core visualizer, the AI layer, and sharing (M1 to M3) are polished: deployed, tested, and documented.

## Steps
1. List every field in `docs/trace-schema.md`.
2. For each field, ask whether a JavaScript, Java, or C program could produce it. Mark fields that are Python-only.
3. Check that references can describe a pointer or a JavaScript object.
4. Rename or generalize marked fields, and raise `schemaVersion` if the shape changes.
5. Write `docs/decisions/0003-language-neutral-trace.md` with Context, Decision, and Consequences.

## Resources
- Architecture decision records: https://adr.github.io
- JSON Schema: https://json-schema.org/understanding-json-schema/

## Done when
- [ ] Every field is marked neutral or fixed
- [ ] The decision record exists

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
