# feat: run the tracer in the browser with Pyodide in a Web Worker
Labels: type: feature, area: frontend, area: tracer, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Press Run, and the user's code is traced in the browser without freezing the page.

## Before you start
Finish the Web Workers and Pyodide learning issue.

## Steps
1. Make the editor editable and add a Run button.
2. Create `src/worker/tracer.worker.ts`. It loads Pyodide once, then waits for messages.
3. Make your Python tracer available to the worker. Keep one source of truth: copy `tracer/tracer.py` into the build with a small script, or import it as raw text. Do not maintain two copies by hand.
4. When the worker receives code, run the tracer inside Pyodide and send the resulting trace back with `postMessage`.
5. Validate the returned trace with your Zod schema, then put it in the store.
6. Show a clear 'Loading Python' state while Pyodide loads, and a 'Running' state during a run.
7. Check that you can still click buttons while a long program traces.

## Resources
- Pyodide in a Web Worker: https://pyodide.org/en/stable/usage/webworker.html
- Pyodide, running Python code: https://pyodide.org/en/stable/usage/quickstart.html
- Vite, using Web Workers: https://vite.dev/guide/features.html#web-workers

## Done when
- [ ] Pressing Run on factorial shows steps from the real tracer
- [ ] The page stays responsive while tracing
- [ ] There is only one copy of the tracer source in the repo

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
