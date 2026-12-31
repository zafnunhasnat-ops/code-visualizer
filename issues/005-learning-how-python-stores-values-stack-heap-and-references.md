# learning: how Python stores values: stack, heap and references
Labels: type: learning, area: tracer, priority: must-ship
Milestone: M0 Foundations

## Goal
Understand the difference between a variable and the object it points to, because the heap view is built on this idea.

## Why this matters
The heap panel draws objects and arrows. If you do not truly understand references, the arrows will be wrong and you will not notice.

## Concepts you will meet
- Names, objects, and references
- `id()` and the `is` operator
- Mutable and immutable types
- Why one change can show up under two names

## Steps
1. Read the Python data model introduction on objects, values, and types.
2. In a scratch file, run `a = [1, 2]`, `b = a`, `b.append(3)`, then print `a`, `id(a)`, `id(b)`, and `a is b`. Predict the output first.
3. Repeat with integers and strings (`x = 5`, `y = x`, `y += 1`). Predict, run, and explain why this behaves differently from lists.
4. Write a function that changes a list passed to it, and another that tries to change an integer passed to it. Explain the difference.
5. Look up the 'mutable default argument' trap and reproduce it once.
6. In your note, draw (as text or a photo of a sketch) a stack and heap picture for `linked_list.py` from your examples.
7. Write your note at `docs/notes/04-stack-heap-references.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- Python data model, objects and types: https://docs.python.org/3/reference/datamodel.html#objects-values-and-types
- Ned Batchelder, Facts and myths about Python names and values: https://nedbatchelder.com/text/names.html
- Python FAQ on how arguments are passed: https://docs.python.org/3/faq/programming.html#how-do-i-write-a-function-with-output-parameters-call-by-reference
- Python Tutor, to compare your sketches: https://pythontutor.com

## Done when
- [ ] The note exists at `docs/notes/04-stack-heap-references.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] You predicted each experiment's output before running it
- [ ] You can explain mutable versus immutable in two sentences

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
