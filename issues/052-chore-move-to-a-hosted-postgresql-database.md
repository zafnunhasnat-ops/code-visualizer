# chore: move to a hosted PostgreSQL database
Labels: type: chore, area: infra, area: backend, priority: should-ship
Milestone: M3 Sharing and Launch

## Goal
Saved snippets survive restarts and redeploys.

## Steps
1. Learn why: many free hosts erase local files when the app restarts, so a SQLite file would lose data.
2. Create a free hosted PostgreSQL database with a provider (for example Neon or Supabase) and read its current free-tier limits.
3. Add the PostgreSQL driver to `requirements.txt` and set `DATABASE_URL` in the host dashboard.
4. Set up Alembic so table changes are applied by migration, not by hand.
5. Redeploy and confirm a saved snippet is still there after a restart.

## Resources
- Neon documentation: https://neon.tech/docs/introduction
- Supabase documentation: https://supabase.com/docs
- Alembic tutorial: https://alembic.sqlalchemy.org/en/latest/tutorial.html

## Done when
- [ ] A snippet survives a backend restart
- [ ] Migrations create the table

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
