# feat: share button and short link pages
Labels: type: feature, area: frontend, priority: should-ship
Milestone: M3 Sharing and Launch

## Goal
A Share button creates a link like `/s/abc123` and opening the link loads the saved code.

## Steps
1. Install React Router: `npm install react-router-dom`.
2. Add a route `/s/:id` that fetches the snippet, loads it into the editor, and offers to run it.
3. Add a Share button that saves the code and copies the link, with a visible 'Copied' message.
4. Show a clear 'not found' page for a missing id.
5. Configure Vercel to serve `index.html` for every path so refreshing a link works.
6. Add an end-to-end test for save and open.

## Resources
- React Router: https://reactrouter.com/start/library/installation
- Vercel rewrites: https://vercel.com/docs/projects/project-configuration#rewrites
- Clipboard API: https://developer.mozilla.org/en-US/docs/Web/API/Clipboard_API

## Done when
- [ ] A shared link opens correctly in a private window
- [ ] A bad link shows a not-found page

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
