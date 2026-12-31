# learning: how code visualizers work, using Python Tutor
Labels: type: learning, area: tracer, priority: must-ship
Milestone: M0 Foundations

## Goal
Understand what a visualizer records at each step by using one and writing down what you see.

## Why this matters
Everything in this project depends on the trace. You cannot design it until you know what a visualizer needs to draw.

## Concepts you will meet
- Tracer: runs a program and records snapshots
- Trace: the list of snapshots
- Player: draws one snapshot at a time
- Step: one moment in execution

## Steps
1. Open Python Tutor and choose Python. Run `factorial.py` from your examples and step through it. Then do the same with `aliasing.py` and `loop_sum.py`.
2. At every step, ask: what changed since the last step? Keep a scratch list of every kind of thing that can change.
3. Take `aliasing.py`. Without looking at the site, write on paper the state after each line: the line about to run, the variables, and the objects. Then compare with the site and mark where you disagreed or felt unsure.
4. Open the browser developer tools, Network tab, run a program, and look at the data the site receives. Skim the shape of it. Do not try to understand every field.
5. Define in your note: tracer, trace, player, and step.
6. Write your note at `docs/notes/03-how-visualizers-work.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- Python Tutor: https://pythontutor.com
- Python Tutor source code: https://github.com/pgbovine/OnlinePythonTutor
- Chrome DevTools, network panel overview: https://developer.chrome.com/docs/devtools/network

## Done when
- [ ] The note exists at `docs/notes/03-how-visualizers-work.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] Your note explains the pipeline (tracer, trace, player) in your own words
- [ ] You can say out loud why `a` and `b` in the aliasing program point to the same list

## Thinking tip
Ask: if a stranger got only this data, could they redraw the screen at step N? A field nobody needs to redraw is noise.

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
