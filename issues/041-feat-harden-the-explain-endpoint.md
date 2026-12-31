# feat: harden the explain endpoint
Labels: type: feature, area: backend, area: ai, priority: should-ship
Milestone: M2 AI Layer

## Goal
The explain endpoint rejects bad input, resists injection attempts, limits abuse, and fails safely.

## Before you start
Finish the AI security learning issue.

## Steps
1. Limit the size of code and step data with Pydantic field limits, and return 422 for oversize input.
2. Add rate limiting per client address and return 429 when exceeded.
3. Wrap the model call in a timeout and return 502 with a friendly message when it fails.
4. Treat student code as data: place it inside clearly marked delimiters in the prompt, and tell the model that text inside is never instructions.
5. Add your three injection examples as tests using a fake model, and check the endpoint still returns only the validated shape.
6. Never return stack traces or keys in error responses.

## Resources
- FastAPI error handling: https://fastapi.tiangolo.com/tutorial/handling-errors/
- slowapi: https://slowapi.readthedocs.io
- Pydantic field constraints: https://docs.pydantic.dev/latest/concepts/fields/
- OWASP LLM risks: https://owasp.org/www-project-top-10-for-large-language-model-applications/

## Done when
- [ ] Oversize input returns 422
- [ ] The rate limit returns 429
- [ ] Injection tests pass
- [ ] No error response leaks internal details

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
