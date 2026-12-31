# learning: Web Workers and WebAssembly, and what Pyodide is
Labels: type: learning, area: frontend, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Understand how Python can run inside a browser tab, and why it must run in a background worker.

## Concepts you will meet
- Threads and the browser's main thread
- WebAssembly
- Message passing with `postMessage`

## Steps
1. Read about Web Workers. Write a tiny worker that does a slow loop and sends back a result, and see that the page stays responsive.
2. Read what WebAssembly is, in simple terms.
3. Read the Pyodide quick start and run its example in a scratch page.
4. In your note, explain why running user code in the browser removes the need for a server sandbox, and name two downsides.
5. Measure how long Pyodide takes to load on your machine and write it in the note as a fact you will design around (a loading screen).
6. Write your note at `docs/notes/09-web-workers-and-pyodide.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- Using Web Workers (MDN): https://developer.mozilla.org/en-US/docs/Web/API/Web_Workers_API/Using_web_workers
- WebAssembly concepts (MDN): https://developer.mozilla.org/en-US/docs/WebAssembly/Guides/Concepts
- Pyodide quick start: https://pyodide.org/en/stable/usage/quickstart.html
- Pyodide in a Web Worker: https://pyodide.org/en/stable/usage/webworker.html

## Done when
- [ ] The note exists at `docs/notes/09-web-workers-and-pyodide.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] Your scratch worker runs without freezing the page
- [ ] You can explain in one sentence why a worker is needed

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
