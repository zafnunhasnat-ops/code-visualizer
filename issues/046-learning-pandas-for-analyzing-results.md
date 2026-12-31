# learning: pandas for analyzing results
Labels: type: learning, area: ai, priority: should-ship
Milestone: M2 AI Layer

## Goal
Learn the part of pandas you need to summarize evaluation results in tables.

## Steps
1. Work through the quick introduction to pandas, then the sections on reading data, selecting rows, and grouping.
2. Practice with a small CSV you make yourself: load it, filter rows, count pass and fail per category.
3. Learn how to print a table as Markdown with `DataFrame.to_markdown()`.
4. In your note, show three pandas lines you will reuse and explain what each does.
5. Write your note at `docs/notes/17-pandas-basics.md` in your own words. Do not copy text. End the note with a section called **Open questions**.

## Resources
- pandas, quick introduction: https://pandas.pydata.org/docs/user_guide/10min.html
- pandas getting started tutorials: https://pandas.pydata.org/docs/getting_started/intro_tutorials/index.html
- Kaggle, free pandas micro-course: https://www.kaggle.com/learn/pandas

## Done when
- [ ] The note exists at `docs/notes/17-pandas-basics.md` and is written in your own words
- [ ] The note ends with at least three open questions
- [ ] You can load a CSV, filter it, and group it

## How to submit
Create a branch named `<type>/<issue-number>-<short-name>`, commit in small steps, open a pull request with `Closes #<issue-number>` in the description, and fill in the pull request template. Squash merge when it is ready.
