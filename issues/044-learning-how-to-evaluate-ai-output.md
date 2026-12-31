# learning: how to evaluate AI output
Labels: type: learning, area: ai, priority: should-ship
Milestone: M2 AI Layer

## Goal
Learn why you must measure AI features, and how to build a fair test.

## Steps
1. Read about writing evaluations for language model features, including what makes a good test case.
2. Learn the words: ground truth, test set, pass rate, false positive, regression.
3. Think about how this project has an advantage: the tracer produces ground truth, so many answers can be checked by a program.
4. In your note, design the evaluation: what are the inputs, what facts must an explanation mention, and what counts as a failure?
5. Write your note at `docs/notes/16-evaluating-ai-output.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- Anthropic, develop tests: https://docs.claude.com/en/docs/test-and-evaluate/develop-tests
- Hamel Husain, your AI product needs evals: https://hamel.dev/blog/posts/evals/
- Google, machine learning crash course on testing: https://developers.google.com/machine-learning/crash-course

## Done when
- [ ] The note exists at `docs/notes/16-evaluating-ai-output.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] Your note defines pass and fail for an explanation

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
