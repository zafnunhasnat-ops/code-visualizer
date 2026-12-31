# chore: scaffold the frontend with Vite, React and TypeScript
Labels: type: chore, area: frontend, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
A running, linted, formatted frontend app in the `frontend/` folder.

## Before you start
Finish the TypeScript and React learning issue.

## Steps
1. From the repo root run `npm create vite@latest frontend -- --template react-ts`, then `cd frontend && npm install`.
2. Run `npm run dev` and open the address it prints.
3. Remove the sample content so the page shows just the project name.
4. Add Prettier and confirm ESLint (included by the template) runs with `npm run lint`.
5. Create folders `src/components`, `src/store`, `src/types`, and `src/worker`.
6. Add `frontend/README.md` with the commands to run, build, lint, and test.
7. Extend the CI workflow with a `frontend` job that runs `npm ci`, `npm run lint`, and `npm run build`.

## Resources
- Vite guide: https://vite.dev/guide/
- Prettier: https://prettier.io/docs/en/install
- ESLint getting started: https://eslint.org/docs/latest/use/getting-started

## Done when
- [ ] `npm run dev`, `npm run lint`, and `npm run build` all work
- [ ] The new CI job passes on the pull request

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
