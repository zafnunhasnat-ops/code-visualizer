# learning: WebSockets and real-time rooms
Labels: type: learning, area: backend, priority: additional-feature
Milestone: M4 Additional Features

## Goal
Understand how a server can push messages to many connected browsers.

> **Additional feature.** Only start this after the core visualizer, the AI layer, and sharing (M1 to M3) are polished: deployed, tested, and documented.

## Steps
1. Read how WebSockets differ from normal HTTP requests.
2. Follow the FastAPI WebSockets tutorial and build the chat example.
3. Learn what a room is, and how a server tracks who is connected.
4. In your note, explain what should happen when a client disconnects without saying goodbye.
5. Write your note at `docs/notes/19-websockets.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- MDN, WebSocket API: https://developer.mozilla.org/en-US/docs/Web/API/WebSockets_API
- FastAPI WebSockets: https://fastapi.tiangolo.com/advanced/websockets/

## Done when
- [ ] The note exists at `docs/notes/19-websockets.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] Your chat example works in two browser windows

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
