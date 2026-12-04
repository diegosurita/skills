# implement

Implement a named spec one task at a time, then review until the verdict is positive and summarize the change.

## Purpose

Run each unchecked task in `.docs/specs/<feature-name>/tasks.md` in its own subagent that follows the `tdd` skill, then review the change and adjust blocking findings until the review approves it. After an approval, the agent follows the `summary` skill and reports the summary.

## How to use

Invoke `/implement` and name the spec directory. The agent does not commit unless you ask.

## Install

`implement` follows `tdd`, `review`, and `summary`. Install all four:

```bash
npx skills add diegosurita/skills --skill implement --skill tdd --skill review --skill summary
```
