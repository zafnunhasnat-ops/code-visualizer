# feat: snippets API: save and load code
Labels: type: feature, area: backend, priority: should-ship
Milestone: M3 Sharing and Launch

## Goal
`POST /snippets` saves a program and returns a short id. `GET /snippets/{id}` returns it.

## Before you start
Finish the SQL learning issue.

## Steps
1. Add SQLAlchemy to the backend. Create a `Snippet` model with `id`, `code`, and `created_at`.
2. Read the database address from an environment variable `DATABASE_URL`, defaulting to a local SQLite file for development.
3. Generate short ids with the `secrets` module, and retry if an id already exists.
4. Limit the code size and return 422 when it is too large. Rate-limit saving.
5. Write tests using a temporary database: save then load, bad id returns 404, oversize returns 422.

## Resources
- SQLAlchemy ORM quickstart: https://docs.sqlalchemy.org/en/20/orm/quickstart.html
- Python secrets: https://docs.python.org/3/library/secrets.html
- FastAPI SQL databases: https://fastapi.tiangolo.com/tutorial/sql-databases/

## Done when
- [ ] Saving then loading returns the same code
- [ ] Tests pass locally and in CI

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
