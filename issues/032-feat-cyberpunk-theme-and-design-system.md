# feat: cyberpunk theme and design system
Labels: type: feature, area: design, area: frontend, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
A consistent, readable neon-on-dark look defined in one place and used everywhere.

## Before you start
Finish the design and accessibility learning issue.

## Steps
1. Define colors, spacing, and font sizes as CSS variables in one file.
2. Replace hardcoded colors in components with the variables.
3. Choose one display font and one monospace font, and load them in a way that does not block the page.
4. Add subtle effects: glow on focus and on the current line, an optional scanline overlay, and a short glitch animation on the title.
5. Add a toggle that turns effects off, and respect `prefers-reduced-motion` automatically.
6. Check that every text and background pair meets the contrast ratio from your design note.
7. Make the layout work on a phone-sized screen: panels stack vertically.

## Resources
- CSS custom properties: https://developer.mozilla.org/en-US/docs/Web/CSS/Using_CSS_custom_properties
- Google Fonts: https://fonts.google.com
- CSS gradients, for scanlines: https://developer.mozilla.org/en-US/docs/Web/CSS/gradient/repeating-linear-gradient
- WebAIM contrast checker: https://webaim.org/resources/contrastchecker/

## Done when
- [ ] No hardcoded colors remain in components
- [ ] Effects can be switched off, and reduced-motion is respected
- [ ] The page is usable on a phone-sized screen

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
