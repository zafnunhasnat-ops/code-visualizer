# learning: how tracing differs across languages
Labels: type: learning, area: tracer, priority: additional-feature
Milestone: M4 Additional Features

## Goal
Understand why each language needs its own tracing method, and what the Debug Adapter Protocol offers.

> **Additional feature.** Only start this after the core visualizer, the AI layer, and sharing (M1 to M3) are polished: deployed, tested, and documented.

## Steps
1. Read the overview of the Debug Adapter Protocol (DAP).
2. Read how Node.js exposes debugging through its inspector module.
3. Read the Java Debug Interface overview.
4. In your note, build a table of at least five languages with how each could be traced and how hard it is (easy, medium, hard).
5. In your note, write three ideas that differ between languages (for example references in Python, pointers in C, closures in JavaScript).
6. Write your note at `docs/notes/21-tracing-across-languages.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- Debug Adapter Protocol: https://microsoft.github.io/debug-adapter-protocol/
- Node.js inspector: https://nodejs.org/api/inspector.html
- Java Debug Interface: https://docs.oracle.com/en/java/javase/21/docs/api/jdk.jdi/module-summary.html
- GDB Python API: https://sourceware.org/gdb/current/onlinedocs/gdb.html/Python-API.html

## Done when
- [ ] The note exists at `docs/notes/21-tracing-across-languages.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] Your table compares at least five languages

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
