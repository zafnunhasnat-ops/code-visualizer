# feat: errors, timeouts and truncated-run messages
Labels: type: feature, area: frontend, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
A program that fails, loops forever, or produces too many steps ends with a clear message and the interface stays usable.

## Steps
1. Show Python errors in a banner with the message and line number. Highlight the line in the editor.
2. Show a banner when `truncated` is true, explaining the limit.
3. Add a time limit in the page: if the worker does not answer in a chosen number of seconds, call `worker.terminate()` and start a new worker.
4. Make sure Run works again after a timeout or error.
5. Test with `while True: pass`, a syntax error, and a runtime error.

## Resources
- Worker.terminate(): https://developer.mozilla.org/en-US/docs/Web/API/Worker/terminate
- Python exceptions: https://docs.python.org/3/tutorial/errors.html

## Done when
- [ ] An infinite loop ends with a message and the page keeps working
- [ ] Syntax errors show the line number

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
