# feat: backend skeleton with settings, CORS and a health check
Labels: type: feature, area: backend, priority: should-ship
Milestone: M2 AI Layer

## Goal
A running FastAPI server that reads its settings from environment variables and has a health endpoint.

## Before you start
Finish the HTTP and FastAPI learning issue.

## Steps
1. Inside `backend/`, create `app/main.py`, `app/config.py`, and `requirements.txt`.
2. Install `fastapi`, `uvicorn`, `pydantic-settings`, and `slowapi`. Put them in `requirements.txt`.
3. Write `GET /health` that returns `{"status": "ok"}`.
4. In `config.py`, read `ALLOWED_ORIGINS`, `ANTHROPIC_API_KEY`, and `ANTHROPIC_MODEL` from the environment. Never write a key in code.
5. Add CORS middleware that allows only the origins in `ALLOWED_ORIGINS`.
6. Create `backend/.env.example` with placeholder values and confirm `.env` is ignored by git.
7. Run `uvicorn app.main:app --reload` from `backend/` and open `/docs`.
8. Write a test with FastAPI's `TestClient` for `/health` and add a `backend` job to CI.

## Resources
- FastAPI first steps: https://fastapi.tiangolo.com/tutorial/first-steps/
- Pydantic settings: https://docs.pydantic.dev/latest/concepts/pydantic_settings/
- The Twelve-Factor App, config: https://12factor.net/config
- FastAPI testing: https://fastapi.tiangolo.com/tutorial/testing/

## Done when
- [ ] `/health` works in the browser and its test passes in CI
- [ ] No secret appears in any committed file

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
