# learning: SVG basics and drawing boxes with arrows
Labels: type: learning, area: frontend, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Learn how to draw shapes and arrows in the browser, because the heap view is a drawing.

## Steps
1. Work through the SVG tutorial sections on basic shapes, text, paths, and markers.
2. Draw by hand in a scratch HTML file: three boxes with text, and an arrow between two of them using a `path` and a `marker`.
3. Learn how to place elements by calculation: write a small function that takes an index and returns an x and y position for a box in a grid.
4. Learn how React renders SVG elements (they work like normal elements).
5. In your note, explain how you would draw an arrow from one element to another when you know their positions.
6. Write your note at `docs/notes/10-svg-basics.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- SVG tutorial (MDN): https://developer.mozilla.org/en-US/docs/Web/SVG/Tutorial
- SVG markers: https://developer.mozilla.org/en-US/docs/Web/SVG/Reference/Element/marker
- SVG paths: https://developer.mozilla.org/en-US/docs/Web/SVG/Tutorial/Paths

## Done when
- [ ] The note exists at `docs/notes/10-svg-basics.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] Your scratch file draws boxes and an arrow with a head
- [ ] You can explain how coordinates work in SVG

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
