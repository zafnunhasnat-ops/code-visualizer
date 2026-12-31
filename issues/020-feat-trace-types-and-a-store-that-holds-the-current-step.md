# feat: trace types and a store that holds the current step
Labels: type: feature, area: frontend, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
The frontend understands the trace format in TypeScript and knows which step is current.

## Concepts you will meet
- Global state versus component state
- Runtime validation versus compile-time types

## Steps
1. Write TypeScript types for the trace in `src/types/trace.ts`, matching `docs/trace-schema.md` field by field.
2. Install Zustand and Zod: `npm install zustand zod`.
3. Write a Zod schema that checks a loaded trace at runtime. Data from outside your code must be validated, even if you wrote the producer.
4. Create a store with `trace`, `currentStep`, and actions `next`, `prev`, `goTo(n)`. Make these stay within valid bounds.
5. Load `examples/factorial.trace.json` at start. Show 'Step X of Y' on the page.
6. Install Vitest and write tests for the store: stepping past the end does nothing, stepping before the start does nothing.

## Resources
- Zustand: https://zustand.docs.pmnd.rs/getting-started/introduction
- Zod: https://zod.dev
- Vitest guide: https://vitest.dev/guide/

## Done when
- [ ] The page shows the current step number
- [ ] Tests prove the step number never leaves the valid range
- [ ] An invalid trace is rejected with a readable error

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
