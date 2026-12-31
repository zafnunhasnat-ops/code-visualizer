# learning: security for AI apps: prompt injection and abuse
Labels: type: learning, area: ai, area: backend, priority: should-ship
Milestone: M2 AI Layer

## Goal
Learn how a hostile user can try to make a language model misbehave, and how to build defenses.

## Steps
1. Read about prompt injection: what it is and why code a student pastes in counts as untrusted input.
2. Write three examples of code that includes a comment trying to give the model new instructions, such as asking it to ignore the rules.
3. Read about the main risks in the OWASP list for language model applications.
4. In your note, list for this project: what is untrusted input, what is the worst a model could be tricked into doing here, and one defense for each.
5. Learn about rate limiting and why it protects both cost and availability.
6. Write your note at `docs/notes/15-ai-security.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- OWASP Top 10 for LLM applications: https://owasp.org/www-project-top-10-for-large-language-model-applications/
- Simon Willison on prompt injection: https://simonwillison.net/series/prompt-injection/
- slowapi documentation: https://slowapi.readthedocs.io

## Done when
- [ ] The note exists at `docs/notes/15-ai-security.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] Your note lists untrusted inputs and a defense for each
- [ ] You wrote three injection test inputs for the next issue

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
