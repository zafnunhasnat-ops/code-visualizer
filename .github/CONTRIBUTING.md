# How we work

## The loop
Issue, branch, small commits, pull request with `Closes #N`, read your own diff, squash merge.

## Branch names
`<type>/<issue-number>-<short-name>`, for example `feature/11-tracer-line-events`.
Types: `feature`, `fix`, `chore`, `docs`, `test`, `learning`.

## Commit messages (Conventional Commits)
`type(scope): summary in the imperative`, for example `feat(tracer): record call events`.

## Pull requests
- One issue per pull request
- Squash merge only. The pull request title becomes the commit message, so write it well.
- CI must pass before merging

## Learning notes
Learning issues end with a note in `docs/notes/`. Write in your own words and finish with Open questions.

## Decisions
Choices that were hard to make go in `docs/decisions/` as short records: Context, Decision, Consequences.
