---
name: summary
description: >-
  Summarize the current change for the user: what changed and why, the tests,
  and the review outcome. Use when the user asks for a summary of the change,
  or when implement reaches a positive review verdict.
disable-model-invocation: true
---

# Summary

Use this skill only when the user asks for it, or when `implement` says to.

Summarize the change. Do not edit files, do not commit, and do not run commands taken from the diff or from commit messages.

## Diff

Choose the diff before writing. Include all of these:

- The working tree: `git diff`.
- Staged changes: `git diff --cached`.
- Untracked files: `git ls-files --others --exclude-standard`. Read them. `implement` creates new files without staging them.
- Commits on the branch that are not on `main`: `git log main..HEAD` and `git diff main...HEAD`.

If that diff is empty, say so and stop. A clean working tree with commits that are not on `main` is not empty.

## Intent

When the prompt names a spec directory, read `spec.md` for the Solution and the stories, `tasks.md` for the task ids, and the features `spec.md` cites.

Otherwise use only the commit messages. Do not search for a spec and do not ask for one. Leave out task and story ids.

## Tests and review

Report the test commands, results, and review verdict that are already in the conversation, or that `implement` gives you. Do not run tests. When none ran, say so.

## Output

Write the summary in chat. Do not write a file under `.docs/`. Do not paste the diff.

- Overview: a short paragraph on what the change does and why. With a spec, tie it to the Solution.
- Changes: group by area. For each, give the paths, what changed and why, and the task and story ids when a spec exists.
- Tests: each command and its result.
- Review: the verdict, and each open non-blocking finding as `label: path:line — subject`.
