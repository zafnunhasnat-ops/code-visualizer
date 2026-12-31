# learning: CRDTs and shared text editing
Labels: type: learning, area: collab, priority: additional-feature
Milestone: M4 Additional Features

## Goal
Understand why simultaneous editing is hard and what a CRDT guarantees.

> **Additional feature.** Only start this after the core visualizer, the AI layer, and sharing (M1 to M3) are polished: deployed, tested, and documented.

## Steps
1. Read the introduction on crdt.tech.
2. Read the Yjs documentation overview.
3. Explain in your note, with a two-person example, what goes wrong if two people edit the same text and the server simply keeps the last message.
4. Write your note at `docs/notes/20-crdts-and-yjs.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- CRDT resources: https://crdt.tech
- Yjs documentation: https://docs.yjs.dev
- y-monaco: https://github.com/yjs/y-monaco

## Done when
- [ ] The note exists at `docs/notes/20-crdts-and-yjs.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] You can explain what a CRDT promises in two sentences

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
