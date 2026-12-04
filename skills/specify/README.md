# specify

Create spec-driven development artifacts from an agreed plan.

## Purpose

Turn a confirmed plan into `spec.md`, `plan.md`, and `tasks.md` under `.docs/specs/<feature-name>/`. `<feature-name>` is the plan title in kebab-case. Spec directories have no number. `.docs/specs/` is a history of changes: every plan gets a new directory, and the agent never edits existing spec artifacts. When the directory already exists, the agent asks you for another name. Features are the only existing files it updates, apart from the Status of an ADR that a new ADR supersedes. `spec.md` records the solution. Add a feature under `.docs/feature/` when the plan changes what a user or caller can observe, and an architecture decision record when the plan needs one. When no caller-visible outcome changes, skip the feature.

## How to use

Invoke `/specify` after a plan session. The agent writes the artifacts and stops. Implementation is a separate request.

## Install

`specify` uses the templates from `feature` and `adr`. Install all three:

```bash
npx skills add diegosurita/skills --skill specify --skill feature --skill adr
```
