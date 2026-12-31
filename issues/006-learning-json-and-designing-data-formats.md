# learning: JSON and designing data formats
Labels: type: learning, area: tracer, priority: must-ship
Milestone: M0 Foundations

## Goal
Learn what JSON is and how to think about designing a data format that two programs share.

## Why this matters
The tracer and the player never talk to each other directly. They only share a JSON format, so that format is the most important design in the project.

## Concepts you will meet
- JSON value types
- Serialization
- Producer and consumer
- Schema and versioning

## Steps
1. Read the JSON introduction, then load and dump JSON in Python with the `json` module. Convert a small dictionary to a JSON string and back.
2. Learn the six JSON value types. Find out which Python values JSON cannot store (for example sets and custom objects) and what happens when you try.
3. Read the first parts of the JSON Schema guide, to see how a format can be described and checked.
4. In your note, answer: why does a version number inside a data format help when the format changes later?
5. In your note, answer: what is the difference between data a program produces and data another program consumes, and why does a written contract between them help?
6. Write your note at `docs/notes/05-json-and-data-formats.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- Introducing JSON: https://www.json.org/json-en.html
- Python json module: https://docs.python.org/3/library/json.html
- JSON Schema, getting started: https://json-schema.org/learn/getting-started-step-by-step
- MDN, working with JSON: https://developer.mozilla.org/en-US/docs/Learn_web_development/Core/Scripting/JSON

## Done when
- [ ] The note exists at `docs/notes/05-json-and-data-formats.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] You can read and write JSON in Python
- [ ] You can explain why a format should carry a version number

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
