# chore: set up the repo structure, README and gitignore
Labels: type: chore, area: infra, priority: must-ship
Milestone: M0 Foundations

## Goal
Give the repository a clear structure and a README before any feature code exists.

## Why this matters
A repository that looks organized tells a visitor you work like an engineer. It also gives every later task an obvious home.

## Steps
1. This issue is closed by the bootstrap pull request you open during setup. Before that PR, check that these folders exist: `tracer/`, `backend/`, `examples/`, `evals/`, `docs/notes/`, `docs/decisions/`, `scripts/`, `issues/`, `.github/`.
2. Check that `README.md` explains the project, the milestones, and the real status of each feature.
3. Check that `.gitignore` covers Python files, Node files, editor files, and `.env` secret files.
4. Check that the two decision records exist in `docs/decisions/`.

## Resources
- Conventional Commits (commit message style): https://www.conventionalcommits.org/en/v1.0.0/
- GitHub docs, about READMEs: https://docs.github.com/en/repositories/managing-your-repositories-and-their-settings-and-features/customizing-your-repository/about-readmes

## Done when
- [ ] The bootstrap pull request is merged with squash
- [ ] This issue closed automatically when the PR merged

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
