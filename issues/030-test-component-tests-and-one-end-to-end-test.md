# test: component tests and one end-to-end test
Labels: type: test, area: frontend, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Automated tests for the interface, plus one test that opens the real page in a real browser.

## Steps
1. Install Testing Library: `npm install -D @testing-library/react @testing-library/jest-dom jsdom`.
2. Write component tests: `CallStack` renders the right frames, `Variables` marks changes, controls stay in range.
3. Install Playwright and write one end-to-end test: open the page, click Run on the sample program, step forward, and check the highlighted line moves.
4. Add `npm test` to the frontend CI job. Run the end-to-end test in CI too if it is reliable; otherwise document how to run it locally.

## Resources
- Testing Library for React: https://testing-library.com/docs/react-testing-library/intro/
- Vitest: https://vitest.dev/guide/
- Playwright: https://playwright.dev/docs/intro

## Done when
- [ ] `npm test` passes locally and in CI
- [ ] The end-to-end test runs and passes

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
