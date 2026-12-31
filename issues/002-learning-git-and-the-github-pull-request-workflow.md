# learning: Git and the GitHub pull request workflow
Labels: type: learning, area: infra, priority: must-ship
Milestone: M0 Foundations

## Goal
Be able to do the full loop without looking anything up: branch, commit, push, pull request, squash merge, sync.

## Why this matters
Every task in this project ends with a pull request. Git mistakes cost time, so it is worth learning the model, not memorizing commands.

## Concepts you will meet
- Working directory, staging area, and commits
- Branches and why we use them
- Pull requests and squash merging

## Steps
1. Do the interactive course, main and remote sections, so you see branches drawn as pictures.
2. Read the Pro Git chapters on basics and branching.
3. In your note, explain in one sentence each: `git status`, `git add`, `git commit`, `git push`, `git pull`, `git checkout -b`.
4. In your note, explain what a squash merge does to a branch's history.
5. In your note, explain what `Closes #N` in a pull request does and why it helps.
6. Practice once on a throwaway file in a throwaway branch, then delete the branch.
7. Write your note at `docs/notes/01-git-workflow.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- Learn Git Branching (interactive): https://learngitbranching.js.org
- Pro Git book, free: https://git-scm.com/book/en/v2
- GitHub, linking a pull request to an issue: https://docs.github.com/en/issues/tracking-your-work-with-issues/using-issues/linking-a-pull-request-to-an-issue
- GitHub CLI manual: https://cli.github.com/manual/

## Done when
- [ ] The note exists at `docs/notes/01-git-workflow.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] You can run the whole loop once from memory

## Thinking tip
When Git prints something surprising, read it literally. Git is almost always describing the current state accurately.

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
