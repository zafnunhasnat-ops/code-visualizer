# feat: variables panel with change highlighting
Labels: type: feature, area: frontend, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Show the variables of the current frame, highlight the ones that just changed, and show references as links to heap objects.

## Steps
1. Create `src/components/Variables.tsx` using the top frame's locals.
2. Show simple values as text. Show references as a label such as `list #2`.
3. Compare with the previous step and highlight values that changed.
4. Let the user choose which frame to inspect by clicking it in the call stack panel (store `selectedFrame` in the store).
5. Add tests for the 'changed since the previous step' logic. Keep that logic in a plain function, not inside the component, so it is easy to test.

## Resources
- React, state: https://react.dev/learn/state-a-components-memory
- Vitest guide: https://vitest.dev/guide/

## Done when
- [ ] Changed values are highlighted correctly on every step of `loop_sum.py`
- [ ] The change-detection function has unit tests

## Thinking tip
Pull logic out of components into small pure functions. They are easier to test and to reuse.

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
