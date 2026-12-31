# feat: JavaScript tracer
Labels: type: feature, area: tracer, priority: additional-feature
Milestone: M4 Additional Features

## Goal
A second language that produces the same trace format, so the player works without changes.

> **Additional feature.** Only start this after the core visualizer, the AI layer, and sharing (M1 to M3) are polished: deployed, tested, and documented.

## Steps
1. Compare approaches: an interpreter written in JavaScript that can pause after each step, or the Node inspector. Write your choice and reasons in `docs/decisions/0005-javascript-tracer.md`.
2. Try a step-able interpreter such as JS-Interpreter in a scratch page to see what it can and cannot do.
3. Build `tracer/languages/javascript` (or a worker module) that outputs the same step, stack, and heap shapes.
4. Add JavaScript examples and golden tests.
5. Add JavaScript to the language picker and test the whole flow.

## Resources
- JS-Interpreter: https://github.com/NeilFraser/JS-Interpreter
- Acorn parser: https://github.com/acornjs/acorn
- Node.js inspector: https://nodejs.org/api/inspector.html
- javascript.info: https://javascript.info

## Done when
- [ ] A JavaScript example steps in the same player
- [ ] The decision record explains the chosen approach

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
