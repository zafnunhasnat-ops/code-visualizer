# chore: deploy the frontend to Vercel
Labels: type: chore, area: infra, priority: must-ship
Milestone: M1 Core Visualizer

## Goal
A public link anyone can open to use the visualizer.

## Steps
1. Create a free Vercel account and connect your GitHub account.
2. Import the repository. Set the root directory to `frontend`. The framework preset is Vite.
3. Deploy. Open the public link on your phone and in a private browser window.
4. Check that Pyodide loads and that a program can be traced on the deployed site.
5. Add the link to the README.

## Resources
- Vercel, deploying Vite: https://vercel.com/docs/frameworks/frontend/vite
- Vercel, monorepos and root directory: https://vercel.com/docs/monorepos

## Done when
- [ ] The public link works on a phone and a desktop
- [ ] The README has the link

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
