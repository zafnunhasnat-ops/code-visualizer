# learning: Python refresher for building a tracer
Labels: type: learning, area: tracer, priority: must-ship
Milestone: M0 Foundations

## Goal
Get comfortable with the Python features this project depends on, and create the sample programs that become test cases later.

## Why this matters
The tracer is a Python program that watches other Python programs. You will understand it faster if you already wrote the programs it will watch.

## Concepts you will meet
- Functions and recursion
- Lists, dictionaries, and classes
- Exceptions with try/except
- Virtual environments
- Automated tests

## Steps
1. Work through the official tutorial sections on functions, lists, dictionaries, classes, and errors. Skip anything you already know well.
2. Create these programs in `examples/`, each short and runnable: `factorial.py` (recursive), `fibonacci.py` (recursive), `loop_sum.py` (a for loop with a running total), `aliasing.py` (two names for one list, then a change), `linked_list.py` (a small `Node` class and a list of three nodes), `error.py` (a function that raises an error, caught with try/except).
3. Run each one in your terminal and confirm it prints what you expect.
4. Learn what a virtual environment is, and create one in the repo root with `python3 -m venv .venv`. Activate it with `source .venv/bin/activate`.
5. Write a tiny `pytest` test that checks `factorial(5)` equals 120. Run it.
6. In your note, list three things in Python you were not sure about, and what you learned about each.
7. Write your note at `docs/notes/02-python-refresher.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- Official Python tutorial: https://docs.python.org/3/tutorial/
- Automate the Boring Stuff, free book: https://automatetheboringstuff.com
- CS50's Introduction to Programming with Python, free course: https://cs50.harvard.edu/python/
- Python virtual environments: https://docs.python.org/3/tutorial/venv.html
- pytest getting started: https://docs.pytest.org/en/stable/getting-started.html

## Done when
- [ ] The note exists at `docs/notes/02-python-refresher.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] All six example programs exist in `examples/` and run without errors
- [ ] The pytest test passes locally

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
