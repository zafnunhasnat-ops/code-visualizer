# feat: code editor, step controls and current-line highlight
Labels: type: feature, area: frontend, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Show the program in an editor, step through it with buttons and a slider, and highlight the line that is about to run.

## Steps
1. Install the editor: `npm install @monaco-editor/react`.
2. Show the trace's `code` in a Monaco editor, read-only for now.
3. Add Previous, Next, and a range slider wired to the store.
4. Highlight the current step's line with Monaco decorations, using a CSS class for the color. Scroll the line into view.
5. Add keyboard shortcuts: left and right arrows.
6. Record a short screen capture of stepping through factorial and add it to the pull request description.

## Resources
- Monaco React wrapper: https://github.com/suren-atoyan/monaco-react
- Monaco editor API: https://microsoft.github.io/monaco-editor/typedoc/
- React, responding to events: https://react.dev/learn/responding-to-events

## Done when
- [ ] Stepping moves the highlight to the right line, forward and backward
- [ ] The slider, buttons, and arrow keys agree with each other

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
