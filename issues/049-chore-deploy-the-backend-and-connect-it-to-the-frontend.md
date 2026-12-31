# chore: deploy the backend and connect it to the frontend
Labels: type: chore, area: infra, area: backend, priority: should-ship
Milestone: M2 AI Layer

## Goal
The backend runs on a public address and the deployed frontend uses it.

## Steps
1. Write `backend/Dockerfile` that installs requirements and runs uvicorn.
2. Pick a host (Render, Fly.io, or Railway) and read its current free-tier rules before choosing.
3. Set `ANTHROPIC_API_KEY`, `ANTHROPIC_MODEL`, and `ALLOWED_ORIGINS` in the host's dashboard. Never commit them.
4. Set `VITE_API_URL` in Vercel to the backend address and redeploy.
5. Set a monthly spending limit with your model provider and confirm that it is active.
6. Add simple logging: request count, status codes, and errors, but never log user code or keys.
7. Test the explain feature from the public site.

## Resources
- Docker get started: https://docs.docker.com/get-started/
- Render, deploy FastAPI: https://render.com/docs/deploy-fastapi
- Fly.io Python: https://fly.io/docs/python/
- Railway docs: https://docs.railway.com
- Vite env variables: https://vite.dev/guide/env-and-mode

## Done when
- [ ] The public site gets explanations from the public backend
- [ ] No secret is in the repo or the frontend bundle
- [ ] A spending limit is set

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
