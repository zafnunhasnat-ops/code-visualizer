# feat: language plugin interface
Labels: type: feature, area: tracer, area: frontend, priority: additional-feature
Milestone: M4 Additional Features

## Goal
Adding a language means adding one tracer module and one configuration entry. The player does not change.

> **Additional feature.** Only start this after the core visualizer, the AI layer, and sharing (M1 to M3) are polished: deployed, tested, and documented.

## Steps
1. Define a `LanguageTracer` interface (a Python `Protocol`) with one method that takes code and returns a trace.
2. Move the Python tracer into `tracer/languages/python.py` implementing the interface.
3. Create a registry that maps language names to tracers.
4. In the frontend, create a language list with name, editor mode, and starter code. Add a language picker.
5. Check that the trace for `factorial.py` is identical before and after the change, using your golden test.
6. Write `docs/decisions/0004-language-plugins.md`.

## Resources
- Python Protocol: https://docs.python.org/3/library/typing.html#typing.Protocol
- Strategy pattern: https://refactoring.guru/design-patterns/strategy
- Monaco languages: https://microsoft.github.io/monaco-editor/monarch.html

## Done when
- [ ] The Python tracer loads through the registry
- [ ] Existing tests pass unchanged

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
