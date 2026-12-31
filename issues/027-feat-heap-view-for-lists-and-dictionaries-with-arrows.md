# feat: heap view for lists and dictionaries, with arrows
Labels: type: feature, area: frontend, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Draw heap objects as boxes and draw an arrow from each variable that refers to one.

## Steps
1. Create `src/components/Heap.tsx`. Render each heap object as a labeled box.
2. Draw a list as a row of cells, one cell per item. Draw a dictionary as rows of key and value.
3. Choose a simple layout: objects placed in a grid in the order of their ids.
4. Give every variable row and heap box a stable DOM id or ref so you can measure positions.
5. Draw an arrow from each variable that holds a ref to the matching heap box, as an SVG path that updates when the step changes.
6. Test with `aliasing.py`: one list box and two arrows pointing at it.

## Resources
- SVG tutorial: https://developer.mozilla.org/en-US/docs/Web/SVG/Tutorial
- React refs: https://react.dev/learn/manipulating-the-dom-with-refs
- getBoundingClientRect: https://developer.mozilla.org/en-US/docs/Web/API/Element/getBoundingClientRect

## Done when
- [ ] `aliasing.py` shows one list with two arrows
- [ ] Arrows move correctly as you step
- [ ] Dictionaries render key and value cells

## Thinking tip
Start with boxes and no arrows. Get the boxes right, then add arrows.

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
