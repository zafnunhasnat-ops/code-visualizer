# 0001: Run user code in the browser

**Status:** Accepted

## Context
The product visualizes code execution and should be free to operate. Running strangers' code on a server needs sandboxing, resource limits, and costs money per run.

## Decision
Run Python in the visitor's browser with Pyodide (WebAssembly) inside a Web Worker. The backend never executes user code. It only calls the AI model, stores shared snippets, and relays live-session messages.

## Consequences
- No server-side code execution, which removes the main security and cost risk
- The page stays responsive because tracing runs off the main thread
- First load is slower because Pyodide must download
- Languages that cannot run in the browser are out of scope at launch

## Alternatives considered
- A container sandbox per run: flexible, but costly and a large attack surface
- A third-party code execution service: quick to build, but adds cost, limits, and a dependency
