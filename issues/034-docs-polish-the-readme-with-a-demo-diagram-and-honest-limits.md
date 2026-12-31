# docs: polish the README with a demo, diagram and honest limits
Labels: type: docs, area: infra, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Turn the README into the front door of the project.

## Steps
1. Record a short screen capture of stepping through recursion and save it as `docs/assets/demo.gif`.
2. Draw the architecture diagram (an image or a Mermaid diagram) and add it.
3. Update the feature checklist: tick only what is merged and working.
4. Add the live link and the CI badge.
5. Write a Limitations section that lists what does not work yet.

## Resources
- Mermaid diagrams in GitHub: https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/creating-diagrams
- Make a README: https://www.makeareadme.com
- ScreenToGif or similar for recordings: https://www.screentogif.com

## Done when
- [ ] The README shows a demo, a diagram, and real feature status
- [ ] A stranger can understand the project from the README alone

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
