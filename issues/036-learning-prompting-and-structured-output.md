# learning: prompting and structured output
Labels: type: learning, area: ai, priority: should-ship
Milestone: M2 AI Layer

## Goal
Learn how to ask a model for output that a program can read and trust, not just a paragraph.

## Steps
1. Read the prompt engineering overview from start to finish.
2. Learn about system prompts, giving examples in a prompt, and asking for output in a fixed format such as JSON.
3. In the provider's web console or chat, try one task five ways: ask for an explanation of a loop with a vague prompt, then with a clear role, then with an example, then with a required JSON shape, then with the instruction 'say you do not know if the data does not show it'. Compare the results.
4. Write the five prompts and your observations in your note.
5. Read about validating model output with a schema, and why you must still check the parsed result even when you asked for JSON.
6. Write your note at `docs/notes/13-prompting-and-structured-output.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- Anthropic prompt engineering overview: https://docs.claude.com/en/docs/build-with-claude/prompt-engineering/overview
- Prompt Engineering Guide: https://www.promptingguide.ai
- DeepLearning.AI short courses: https://www.deeplearning.ai/short-courses/
- Pydantic models for validation: https://docs.pydantic.dev/latest/concepts/models/

## Done when
- [ ] The note exists at `docs/notes/13-prompting-and-structured-output.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] Your note compares five versions of one prompt
- [ ] You can explain why JSON from a model still needs validation

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
