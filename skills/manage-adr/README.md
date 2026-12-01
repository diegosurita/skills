# manage-adr

Record an architecture decision as a Markdown ADR under `.docs/ADR/` using Michael Nygard's template.

## Purpose

Use this skill for a decision that is hard to reverse or that sets a boundary for later work: stack, module split, persistence, or a cross-module contract. It writes one file per decision and supersedes an accepted decision instead of rewriting it. The new record lists the decision it supersedes, and the old record's Status points at the new one. That Status is the only change made to the old record.

## How to use

Invoke `/manage-adr` to record an architecture decision. The agent copies `template.md` to `.docs/ADR/NNNN-<decision-name>.md` and fills in the title, Status, Context, Decision, and Consequences.

## Install

```bash
npx skills add diegosurita/skills --skill manage-adr
```
