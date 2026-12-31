# feat: diagnose the mistake and generate a practice question
Labels: type: feature, area: ai, area: tracer, priority: should-ship
Milestone: M2 AI Layer

## Goal
When a prediction is wrong, name the likely misunderstanding and produce a similar practice problem whose correct answer is computed by the tracer, not guessed by the model.

## Why this matters
This is the idea that makes the AI trustworthy: the model creates the question, and a program verifies the answer.

## Steps
1. Extend the gap-explanation prompt to also output a short `misconception` label from a fixed list you define (for example: aliasing, off-by-one, mutable versus immutable, scope, recursion order).
2. Add `POST /practice`. The model returns a new small program that targets the same misconception.
3. On the backend, run the new program through your tracer to get the true output. Never ask the model for the answer.
4. Reject the practice question if it fails to run, runs too long, or has no output.
5. Show it in the interface as a new predict-the-output round, using the real output as the answer.
6. Add tests with a fake model that returns good and bad programs.

## Resources
- Your tracer and the predict mode
- Anthropic prompt engineering: https://docs.claude.com/en/docs/build-with-claude/prompt-engineering/overview
- Python `subprocess` and safe execution warnings: https://docs.python.org/3/library/subprocess.html

## Done when
- [ ] A wrong prediction leads to a labeled misconception and a new practice question
- [ ] The expected answer always comes from the tracer
- [ ] Bad generated programs are rejected

## Thinking tip
Run generated code only inside the same safe tracer limits (step limit and time limit). Never run it directly on the server without those limits. If you cannot do this safely on the server, run the verification in the browser worker instead.

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
