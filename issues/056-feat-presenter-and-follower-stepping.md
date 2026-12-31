# feat: presenter and follower stepping
Labels: type: feature, area: backend, area: frontend, priority: additional-feature
Milestone: M4 Additional Features

## Goal
One person presents; others join a room and see the same step live.

> **Additional feature.** Only start this after the core visualizer, the AI layer, and sharing (M1 to M3) are polished: deployed, tested, and documented.

## Steps
1. Add `/ws/{room}` to the backend. Keep a set of connections per room.
2. Forward `{ "step": n }` messages from the presenter to followers. Reject step messages from followers.
3. Generate the room code on the server, and make it hard to guess.
4. Show the number of people in the room and a Presenter or Follower badge.
5. Clean up closed connections and delete empty rooms.
6. Limit room size and message rate.

## Resources
- FastAPI WebSockets: https://fastapi.tiangolo.com/advanced/websockets/
- MDN WebSocket API: https://developer.mozilla.org/en-US/docs/Web/API/WebSockets_API

## Done when
- [ ] Two windows show the same step in real time
- [ ] A closed window is removed from the room

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
