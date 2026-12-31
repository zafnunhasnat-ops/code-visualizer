# 0002: The tracer is the truth; the AI only explains

**Status:** Accepted

## Context
Language models produce fluent text that can be wrong. A teaching tool that states wrong facts about a program does harm.

## Decision
- The tracer's output is the only source of truth about what a program did.
- The model receives the recorded trace and must use only facts found in it. It must say so when the trace does not show the answer.
- Model output is parsed and validated against a schema before it reaches the interface.
- Any practice question the model generates gets its correct answer by running the tracer, never by asking the model.
- Explanation quality is measured on a fixed set of 20 programs, and the pass rate is published with its limits.

## Consequences
- Explanations are limited to what the trace contains
- Quality can be measured, which makes changes to prompts testable
- Student code is untrusted input to the model, so prompt-injection defenses are required
