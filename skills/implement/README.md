# implement

Implement a named spec one task at a time, then review until the verdict is positive.

## Purpose

Run each unchecked task in `.docs/specs/NNNN-<feature-name>/tasks.md` in its own subagent that follows the `tdd` skill, then review the change and adjust blocking findings until the review approves it.

## How to use

Invoke `/implement` and name the kebab slug or the full directory name. The agent does not commit unless you ask.

## Install

`implement` follows `tdd` and `review`. Install all three:

```bash
npx skills add diegosurita/skills --skill implement --skill tdd --skill review
```
