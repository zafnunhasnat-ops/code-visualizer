# feat: call stack panel
Labels: type: feature, area: frontend, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
A panel that lists the function calls currently running, so recursion looks like a tower that grows and shrinks.

## Steps
1. Create `src/components/CallStack.tsx` that takes the current step's `stack` as a prop.
2. Draw frames from newest at the top to oldest at the bottom, with the function name and line.
3. Mark the current frame with a distinct style.
4. Animate frames appearing and disappearing with a simple CSS transition (optional: Framer Motion).
5. Test with `fibonacci.py`: scrub the slider and check the stack always matches the trace.

## Resources
- React, rendering lists: https://react.dev/learn/rendering-lists
- React, passing props: https://react.dev/learn/passing-props-to-a-component
- Framer Motion: https://motion.dev/docs/react-quick-start

## Done when
- [ ] The stack panel matches the trace on every step of `factorial.py` and `fibonacci.py`
- [ ] The panel is empty after the program ends

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
