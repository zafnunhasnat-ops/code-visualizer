# learning: how large language models work
Labels: type: learning, area: ai, priority: should-ship
Milestone: M2 AI Layer

## Goal
Understand at a high level what an AI language model does, so you know where it can help in this product and where it cannot.

## Why this matters
You will build features on top of a model. Knowing it predicts likely text, not truth, is what shapes every design choice in this layer.

## Concepts you will meet
- Next-token prediction
- Tokens and context windows
- Why confident answers can be wrong

## Steps
1. Watch the 3Blue1Brown explanation of what a GPT is.
2. Watch Andrej Karpathy's introduction to large language models.
3. Read about tokens and context windows in any model provider's documentation.
4. Learn what these words mean and put each in your note in one sentence: token, context window, temperature, hallucination, system prompt, fine-tuning.
5. In your note, write three jobs in this project where an AI explanation could help a learner, and three where it could mislead.
6. In your note, write how you would test whether an explanation of a trace is correct, using the tracer's output as the truth.
7. Write your note at `docs/notes/12-how-llms-work.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- 3Blue1Brown, But what is a GPT: https://www.youtube.com/watch?v=wjZofJX0v4M
- 3Blue1Brown neural network series: https://www.3blue1brown.com/topics/neural-networks
- Andrej Karpathy, Intro to Large Language Models: https://www.youtube.com/watch?v=zjkBMFhNj_g
- Hugging Face LLM course: https://huggingface.co/learn/llm-course
- Anthropic documentation: https://docs.claude.com

## Done when
- [ ] The note exists at `docs/notes/12-how-llms-work.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] You can explain next-token prediction in two sentences
- [ ] Your list of risky jobs has at least three items

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
