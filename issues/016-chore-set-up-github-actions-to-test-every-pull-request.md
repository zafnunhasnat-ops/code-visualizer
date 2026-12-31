# chore: set up GitHub Actions to test every pull request
Labels: type: chore, area: infra, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
Every pull request automatically runs the linter and tests, and a broken pull request cannot be merged.

## Steps
1. Read the Actions quickstart so you know what a workflow, job, and step are.
2. Create `.github/workflows/ci.yml` that runs on `pull_request` and on pushes to `main`.
3. Add a job named `python` that checks out the code, sets up Python 3.11, installs `requirements-dev.txt`, runs `ruff check .`, then runs `pytest`.
4. Open a pull request and watch the run in the Actions tab. Fix any failure.
5. Break a test on purpose in a throwaway branch, confirm the run fails, then fix it.
6. After the job has run successfully once, go to Settings, Rules, edit the `main` ruleset, and require the `python` check.
7. Add the CI status badge to the top of the README.

## Resources
- GitHub Actions quickstart: https://docs.github.com/en/actions/quickstart
- Workflow syntax: https://docs.github.com/en/actions/writing-workflows/workflow-syntax-for-github-actions
- Building and testing Python: https://docs.github.com/en/actions/use-cases-and-examples/building-and-testing/building-and-testing-python
- Rulesets: https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/about-rulesets

## Done when
- [ ] A passing run appears on a pull request
- [ ] The check is required on `main`
- [ ] The broken-test experiment showed a red run

## Thinking tip
Only require a check after it has run once. A required check that never ran can block every merge.

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
