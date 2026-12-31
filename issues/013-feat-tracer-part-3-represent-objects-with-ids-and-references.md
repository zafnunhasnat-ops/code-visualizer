# feat: tracer part 3, represent objects with ids and references
Labels: type: feature, area: tracer, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Separate simple values from objects, so that two variables pointing at the same list point at the same entry in the heap.

## Steps
1. Decide which values are simple (numbers, text, true/false, none) and write them inline.
2. For lists, dictionaries, tuples, sets, and instances of classes, store the object once in `heap` under an id, and have variables hold `{"ref": id}`.
3. Use `id(obj)` as a start, but map it to small numbers (1, 2, 3...) in the order objects are first seen, so output is easier to read and test.
4. Handle objects that contain themselves (for example a list that contains itself). The tracer must not loop forever.
5. Cap large collections, for example the first 50 items, and record that it was cut with a `truncated` marker.
6. Test with `aliasing.py`: both variables must hold the same `ref`. Then test with `linked_list.py`.

## Resources
- Python `id()`: https://docs.python.org/3/library/functions.html#id
- Python data model: https://docs.python.org/3/reference/datamodel.html
- Your note on stack, heap and references

## Done when
- [ ] `aliasing.py` shows one heap object and two references to it
- [ ] A self-containing list does not crash the tracer
- [ ] Very large lists are cut with a visible marker

## Thinking tip
Python reuses `id` values after an object is deleted. Keep a map during one run so ids stay stable.

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
