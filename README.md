# Code Visualizer

A free, browser-based visualizer that runs Python code one line at a time and shows what is happening inside it: the current line, the call stack, the variables, and the objects in memory. An AI layer then explains steps and quizzes you, and every AI answer is grounded in what the program actually did.

Nothing you type is executed on a server. Python runs inside your browser through WebAssembly.

> **Status: in development.** A feature is ticked below only when it is merged and working. Follow progress in the [Issues](../../issues) and [Milestones](../../milestones) tabs.

**Live demo:** _added at deployment_

![Demo: stepping through a recursive function](docs/assets/demo.gif)

## Why this exists

Beginners cannot see what a program does while it runs. Tools like Python Tutor show it, but many alternatives are paywalled or hard to extend. This project is a free, open version, and it explores three questions:

1. How can a program be recorded step by step so a visualizer can replay it?
2. How can AI help a learner without making things up? The AI never decides what happened. It explains a recording, and the recording is the truth.
3. How can one visualizer support many languages? A language-neutral trace format and a plugin design, with Python first.

## Features

### M0 and M1: Core visualizer (must ship)
- [ ] Python tracer that records a step for every executed line
- [ ] Step player: Previous, Next, slider, keyboard shortcuts
- [ ] Current line highlighted in the editor
- [ ] Call stack panel that shows recursion
- [ ] Variables panel that highlights what changed
- [ ] Heap view: lists, dictionaries, objects, and linked structures with arrows for references
- [ ] Step limit and time limit so runaway programs stop safely, with clear error messages
- [ ] Tests in CI: pytest for the tracer, Vitest and an end-to-end test for the interface
- [ ] Cyberpunk theme with readable contrast and reduced-motion support
- [ ] Deployed frontend

### M2: AI layer (ships second)
- [ ] Plain-English explanation of any step, grounded in the trace
- [ ] Predict-the-output mode with an explanation of any gap
- [ ] Mistake diagnosis and a practice question whose answer is computed by the tracer
- [ ] Backend that keeps the API key on the server, validates input, and rate-limits requests
- [ ] Evaluation set of 20 programs with a published pass rate

### M3: Sharing and launch (ships third)
- [ ] Save a program and open it from a short link
- [ ] Hosted database so saved programs survive restarts
- [ ] Launch checklist: security review, dependency audits, privacy note

### M4: Additional features (only after M1 to M3 are polished)
- [ ] Live sessions: a presenter and followers see the same step
- [ ] Shared code editing
- [ ] Language plugin interface and a JavaScript tracer, plus research into the Debug Adapter Protocol for more languages

## How it works

1. **The tracer** runs the code and records a snapshot after each line: the line, the call stack with local variables, the objects in memory, and the output so far. The list of snapshots is the **trace**.
2. **The player** draws one snapshot at a time. Next, Previous, and the slider only change which snapshot is shown.

The interface never executes user code. It replays data, which is why other languages can plug in later. The trace format is documented in [`docs/trace-schema.md`](docs/trace-schema.md) once the schema issue is done.

```
Browser (React + TypeScript + Vite)
  Editor (Monaco)
  Web Worker running Pyodide (Python in WebAssembly)
     Python tracer (sys.settrace) -> trace JSON
  Player draws step N from the trace (SVG + CSS)
        |
        |  (AI, sharing and live sessions only)
        v
FastAPI backend
  POST /explain, /explain-gap, /practice   model calls; key stays on the server
  POST /snippets, GET /snippets/{id}       saved programs in PostgreSQL
  WebSocket /ws/{room}                     live sessions (M4)
```

## How the AI is kept honest

- The model sees the recorded trace and must use only facts found in it, or say it does not know.
- Model output is validated against a schema before it reaches the screen.
- A generated practice question gets its answer from the tracer, never from the model.
- Pasted code is treated as untrusted input to the model, with prompt-injection defenses and tests.
- Quality is measured on 20 programs with known facts. The pass rate, the model used, and the limits of the check will be published in `evals/results.md`.

## Technical decisions

Short records live in [`docs/decisions/`](docs/decisions/).

| Decision | Why | Trade-off |
|---|---|---|
| Run Python in the browser (Pyodide) | A server would need a sandbox, resource limits, and hosting costs | Slower first load; limited to languages that run in WebAssembly |
| Trace-first design | The player depends only on JSON, not on Python | The format must be designed before the code that uses it |
| The AI explains, it does not decide | Models can sound sure and be wrong | Explanations are limited to what the trace contains |
| Secrets stay on the server | Keys in browser code can be read by anyone | Needs a small backend |
| Work in priority milestones | A smaller finished product beats a larger unfinished one | Some ideas wait |

## Tech stack

| Area | Tools |
|---|---|
| Frontend | React, TypeScript, Vite, Monaco Editor, Zustand, Zod |
| Execution | Pyodide, Web Workers, Python `sys.settrace` |
| Backend | FastAPI, Pydantic, SQLAlchemy, Alembic, slowapi |
| Data | SQLite for development, hosted PostgreSQL in production |
| AI | A language model API with structured prompts, validation, and an evaluation set |
| Testing | pytest, Vitest, Testing Library, Playwright |
| Automation | GitHub Actions |
| Hosting | Vercel (frontend), a container host for the backend |

## Language support

| Tier | Languages | Approach | Status |
|---|---|---|---|
| 1 | Python | Built-in trace hook in the browser | In progress |
| 2 | JavaScript | A step-able interpreter or the Node inspector | Planned (M4) |
| 3 | Others | Plugin interface, and research into the Debug Adapter Protocol | Research (M4) |

Compiled languages such as C or Rust would need a server-side sandbox. This project avoids that on purpose for now.

## Project structure

```
frontend/      React app
backend/       FastAPI server
tracer/        Python tracer and, later, language plugins
examples/      Sample programs and hand-written or generated traces
evals/         Evaluation programs, expected facts, and results
tests/         Python tests
docs/
  notes/       Learning notes, one per learning issue
  decisions/   Short decision records
scripts/       GitHub setup scripts
issues/        Source files for the roadmap issues
.github/       Templates, workflows
```

## Getting started

Requirements: Python 3.11 or newer, Node.js LTS, Git.

```bash
git clone https://github.com/YOUR_USERNAME/code-visualizer.git
cd code-visualizer

# Python tracer (after the tracer issues are done)
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements-dev.txt
python -m tracer examples/factorial.py

# Frontend (after the frontend scaffold issue is done)
cd frontend
npm install
npm run dev
```

## Development workflow

- Every task is an issue with a goal, steps, resources, and a done checklist
- One branch and one pull request per issue, with `Closes #N`
- Conventional Commits for messages
- Squash merge only, with CI required to pass
- Learning issues end with a note in `docs/notes/`

## Testing

```bash
pytest                      # tracer and backend
cd frontend && npm test     # interface
python evals/run_evals.py   # AI explanation evaluation (needs an API key)
```

## Limitations

- Python only at first. Other languages are planned.
- The first run is slower because Python loads into the browser.
- Very long programs are cut off by a step limit, and the interface says so.
- The AI can only explain what the trace recorded.

## License

MIT. See `LICENSE`.
