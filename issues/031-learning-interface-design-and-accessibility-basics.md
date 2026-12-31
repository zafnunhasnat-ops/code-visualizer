# learning: interface design and accessibility basics
Labels: type: learning, area: design, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Learn the design rules that keep a neon theme readable and usable by everyone.

## Steps
1. Read about color contrast and check three color pairs from your planned palette with a contrast checker.
2. Learn CSS custom properties (variables) and how a theme can be defined in one place.
3. Learn what `prefers-reduced-motion` does and when to respect it.
4. Learn keyboard accessibility: can every button be reached and used without a mouse?
5. In your note, write a palette of six colors with names, and the contrast ratio of each text color against its background.
6. Write your note at `docs/notes/11-design-and-accessibility.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- WebAIM contrast checker: https://webaim.org/resources/contrastchecker/
- WCAG contrast guidance: https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html
- CSS custom properties: https://developer.mozilla.org/en-US/docs/Web/CSS/Using_CSS_custom_properties
- prefers-reduced-motion: https://developer.mozilla.org/en-US/docs/Web/CSS/@media/prefers-reduced-motion
- Refactoring UI, practical design tips: https://www.refactoringui.com

## Done when
- [ ] The note exists at `docs/notes/11-design-and-accessibility.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] Your palette note includes contrast ratios
- [ ] You can explain what 4.5 to 1 means

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
