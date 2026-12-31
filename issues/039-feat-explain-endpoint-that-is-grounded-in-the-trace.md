# feat: explain endpoint that is grounded in the trace
Labels: type: feature, area: backend, area: ai, priority: should-ship
Milestone: M2 AI Layer

## Goal
`POST /explain` takes the code and one trace step and returns a short, plain-English explanation that only uses facts from the trace.

## Why this matters
This is where the main design rule appears in code: the trace is the truth and the model only explains it.

## Before you start
Finish the LLM and prompting learning issues. Set a spending limit in your provider's dashboard before testing.

## Steps
1. Install the model provider's Python package (`pip install anthropic`) and add it to `requirements.txt`.
2. Define Pydantic models: `ExplainRequest` (code, step index, the step data, previous step data) and `ExplainResponse` (explanation text, and a list of facts used).
3. Put the prompt text in its own file, `app/prompts.py`, so it can be changed without touching logic.
4. Write the prompt so the model must use only the supplied step data and must say it does not know if the data does not show the answer. Ask for JSON in a fixed shape.
5. Parse and validate the model's JSON. If it is not valid, return a clear error. Do not pass raw model text through.
6. Read the model name from `ANTHROPIC_MODEL`. Check the provider's models page for current names, and pick a small, fast model for this job.
7. Test with the `/docs` page and with `curl`.
8. Write a unit test that replaces the model call with a fake, so tests never spend money.

## Resources
- Anthropic Python SDK: https://github.com/anthropics/anthropic-sdk-python
- Anthropic documentation: https://docs.claude.com
- Prompt engineering overview: https://docs.claude.com/en/docs/build-with-claude/prompt-engineering/overview
- Python `unittest.mock` (for fakes): https://docs.python.org/3/library/unittest.mock.html

## Done when
- [ ] A valid request returns an explanation and the facts it used
- [ ] Invalid model output produces a clean error, not a crash
- [ ] Tests run without calling the real model

## Thinking tip
Log the exact prompt you send while developing. Most prompt bugs are visible the moment you read the final text.

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
