# chore: launch checklist: security, performance and documentation
Labels: type: chore, area: infra, priority: should-ship
Milestone: M3 Sharing and Launch

## Goal
Review everything a stranger could touch before you tell people about the project.

## Steps
1. Search the repo history for secrets (for example with `git log -p` and a search for key-like strings). If any key was ever committed, rotate it.
2. Run `npm audit` and `pip-audit`, and fix or note each finding.
3. Confirm CORS allows only your real frontend address.
4. Confirm rate limits and size limits work on the deployed backend.
5. Add a short privacy note: saved code is stored, and explanations send code to a model provider.
6. Test on a slow connection and a phone. Make sure loading states are clear.
7. Check the README, the live link, the badge, and the demo.

## Resources
- OWASP Top 10: https://owasp.org/www-project-top-ten/
- pip-audit: https://pypi.org/project/pip-audit/
- npm audit: https://docs.npmjs.com/cli/commands/npm-audit
- Chrome Lighthouse: https://developer.chrome.com/docs/lighthouse/overview

## Done when
- [ ] No secret is in the repo history
- [ ] Audits show no unaddressed high-severity issues
- [ ] The privacy note exists

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
