# feat: predict-the-output mode
Labels: type: feature, area: frontend, area: ai, priority: should-ship
Milestone: M2 AI Layer

## Goal
Before running, the learner types what they think the output will be. After running, the real output is compared and any gap is explained.

## Steps
1. Add a 'Predict' text box before Run.
2. After tracing, compare the prediction with the final output, ignoring trailing spaces and line endings.
3. On a match, show a success message. On a mismatch, show both outputs side by side.
4. On a mismatch, offer an 'Explain the difference' button that sends the code, the prediction, and the real trace to the backend. Add a new endpoint `POST /explain-gap` using the same safety rules as `/explain`.
5. Keep a session score (correct and incorrect) in the store.

## Resources
- React forms: https://react.dev/reference/react-dom/components/input
- Your explain endpoint and its prompt file

## Done when
- [ ] A wrong prediction shows the real output and an explanation
- [ ] A right prediction shows a success state
- [ ] The new endpoint has the same limits and tests as `/explain`

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
