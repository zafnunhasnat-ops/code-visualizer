# feat: shared code editing with Yjs
Labels: type: feature, area: collab, area: frontend, priority: additional-feature
Milestone: M4 Additional Features

## Goal
Two people in a room can edit the same code at once.

> **Additional feature.** Only start this after the core visualizer, the AI layer, and sharing (M1 to M3) are polished: deployed, tested, and documented.

## Steps
1. Add Yjs and the Monaco binding to the frontend.
2. Relay Yjs updates through your room WebSocket on the backend.
3. Show remote cursors with names.
4. Test with two browsers, including reconnecting after a dropped connection.
5. Decide and document who can run the tracer and how the trace is shared.

## Resources
- Yjs docs: https://docs.yjs.dev
- y-monaco: https://github.com/yjs/y-monaco

## Done when
- [ ] Two browsers edit the same code without losing text
- [ ] Reconnection works

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
