# summary

Summarize the current change: what changed and why, the tests, and the review outcome.

## Purpose

Give the reader one account of a change. It covers the working tree, staged changes, untracked files, and the branch commits that are not on `main`. When a spec directory is named, the summary ties the change to the spec's Solution and lists task and story ids. Without a spec, it uses the diff and the commit messages. The skill is read-only and writes its summary in chat only. It does not run tests.

## How to use

Invoke `/summary` to summarize the change in the current branch. `implement` follows this skill by itself after a positive review verdict, and its final report is the summary.

## Install

```bash
npx skills add diegosurita/skills --skill summary
```
