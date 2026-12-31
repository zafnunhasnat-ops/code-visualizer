# feat: heap view for objects and linked lists
Labels: type: feature, area: frontend, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Show instances of user classes and chains of nodes, with each reference field drawn as an arrow.

## Steps
1. Make sure the tracer records instance fields as `{ "type": "Node", "fields": { "value": 1, "next": {"ref": 4} } }`. Update the tracer and its tests if needed.
2. In `Heap.tsx`, render an object as a box with one row per field. Draw an arrow for each field that holds a ref.
3. Lay out a chain of nodes left to right by following `next`.
4. Handle cycles: a node that points back to an earlier node must not cause an infinite loop in your layout code.
5. Test with `linked_list.py`: three nodes drawn in a row with correct arrows and a `None` ending.

## Resources
- Python classes: https://docs.python.org/3/tutorial/classes.html
- Linked lists, a refresher: https://www.geeksforgeeks.org/data-structures/linked-list/
- D3 for layout math (optional): https://d3js.org/getting-started

## Done when
- [ ] A three-node linked list draws three boxes with correct arrows
- [ ] A cyclic structure does not freeze the page

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
