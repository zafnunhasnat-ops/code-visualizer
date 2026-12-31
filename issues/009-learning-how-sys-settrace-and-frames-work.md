# learning: how sys.settrace and frames work
Labels: type: learning, area: tracer, priority: must-ship
Milestone: M0 Foundations

## Goal
Understand the one Python feature the tracer is built on.

## Why this matters
This is the engine of the whole tracer. Understanding it now makes the next issues straightforward.

## Concepts you will meet
- A frame is one function call's state
- The trace function runs on every event
- Returning the trace function keeps tracing inside the new frame

## Steps
1. Read the `sys.settrace` documentation.
2. Read about frame objects in the data model, especially `f_lineno`, `f_locals`, `f_code`, and `f_back`.
3. Type this experiment into `scratch/settrace_demo.py` (do not commit the scratch folder), predict its output first and write the prediction in your note, then run it:

   ```python
   import sys

   def tracer(frame, event, arg):
       if frame.f_code.co_filename == __file__:
           print(event, frame.f_lineno, frame.f_code.co_name, frame.f_locals)
       return tracer

   def add(a, b):
       total = a + b
       return total

   sys.settrace(tracer)
   add(2, 3)
   sys.settrace(None)
   ```
4. Change the experiment to print the caller's function name using `frame.f_back`.
5. Explain in your note what each of the four events (`call`, `line`, `return`, `exception`) means.
6. Write your note at `docs/notes/06-sys-settrace.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- sys.settrace documentation: https://docs.python.org/3/library/sys.html#sys.settrace
- Frame objects, data model: https://docs.python.org/3/reference/datamodel.html#frame-objects
- Python inspect module, for reading frames: https://docs.python.org/3/library/inspect.html

## Done when
- [ ] The note exists at `docs/notes/06-sys-settrace.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] You wrote a prediction before running the experiment
- [ ] You can explain why the experiment filters on the file name

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
