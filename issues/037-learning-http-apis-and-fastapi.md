# learning: HTTP, APIs and FastAPI
Labels: type: learning, area: backend, priority: should-ship
Milestone: M2 AI Layer

## Goal
Learn what a web API is and how to write one in Python.

## Steps
1. Learn what HTTP requests and responses are: methods (GET, POST), status codes, headers, and JSON bodies.
2. Use `curl` to call a public API from your terminal and read the response.
3. Work through the FastAPI tutorial: first steps, path parameters, request bodies with Pydantic, and response models.
4. Learn what CORS is and why a browser blocks some requests between different sites.
5. In your note, write one example each of a 200, 400, 404, 422, 429, and 502 response and what each means.
6. Write your note at `docs/notes/14-http-and-fastapi.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- MDN, HTTP overview: https://developer.mozilla.org/en-US/docs/Web/HTTP/Overview
- MDN, HTTP status codes: https://developer.mozilla.org/en-US/docs/Web/HTTP/Status
- FastAPI tutorial: https://fastapi.tiangolo.com/tutorial/
- FastAPI, CORS: https://fastapi.tiangolo.com/tutorial/cors/
- Pydantic: https://docs.pydantic.dev/latest/

## Done when
- [ ] The note exists at `docs/notes/14-http-and-fastapi.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] You can call an API with `curl`
- [ ] Your note explains CORS in your own words

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
