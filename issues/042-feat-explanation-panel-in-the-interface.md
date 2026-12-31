# feat: explanation panel in the interface
Labels: type: feature, area: frontend, area: ai, priority: should-ship
Milestone: M2 AI Layer

## Goal
At any step, the learner can ask 'what is happening here?' and see the explanation.

## Steps
1. Add `VITE_API_URL` in `frontend/.env.example`. Read it with `import.meta.env`.
2. Write a small API client function in `src/api/explain.ts` that sends the request and validates the response with Zod.
3. Add an 'Explain this step' button and a panel that shows loading, the explanation, and errors.
4. Show the 'facts used' list under the explanation so the learner can see where it came from.
5. Handle 429 (too many requests) with a friendly message.
6. Do not call the model automatically on every step. Only call it when the button is pressed, to control cost.

## Resources
- Vite env variables: https://vite.dev/guide/env-and-mode
- MDN fetch: https://developer.mozilla.org/en-US/docs/Web/API/Fetch_API/Using_Fetch
- Zod: https://zod.dev

## Done when
- [ ] The explain button shows an explanation, loading, and error states
- [ ] The facts used are visible
- [ ] No API key exists anywhere in the frontend

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
