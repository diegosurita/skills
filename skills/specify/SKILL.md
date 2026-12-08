---
name: specify
description: >-
  Create spec-driven development artifacts from an agreed plan. Use only when
  the user asks to specify, write the spec, or create SDD artifacts after a
  plan session.
disable-model-invocation: true
---

# Specify

Use this skill only when the user asks for it.

Write the artifacts for a change that already has a confirmed plan. Stop when the artifacts are consistent. Implementation is a separate request.

Read file `<project-root>/.docs/GLOSSARY.md` if exists. That file define the ubiquitous language that must be used in spec artifacts.

If the session has no plan, say so, ask the user the goal of the change and stop.

## Source of scope

The confirmed plan in the conversation is the only source of scope. Read that plan, and read its plan file when the conversation points at one.

Carry into the artifacts only what that plan decided.

## Other plans

The sections below write one change whose outcome for a user or caller changes. One specs directory covers one change, with any number of user stories. Other plans differ:

- No caller-visible change: skip the user stories. Solution states what stays true. Tasks carry no `[USn]` and sit under decision headings.
- Some outcomes change: write stories only for those outcomes. Structural tasks sit under a decision heading.

When you cannot tell whether a caller-visible outcome changes, ask before writing `tasks.md`.

## Specs folder

Never edit, rename, reuse, or delete an existing directory or file under `.docs/specs`. Every confirmed plan becomes a new `.docs/specs/<feature-name>/` directory. When that directory exists, stop and ask the user for another kebab-case name.

Outside `.docs/specs/`, specify may create new BDRs and ADRs, and may change an existing file in one way only: the Status of a BDR or ADR that a new record of the same kind supersedes. Skills `bdr` and `adr` describe that.

## Paths

`<feature-name>` is the plan title in kebab-case.

For the specs directory, check that it does not exist yet:

```bash
[ ! -e ".docs/specs/<feature-name>" ]
```

- Exit `0`: the directory is free. Create it with command `mkdir -p .docs/specs/<feature-name>`, run from the project root directory.
- Exit `1`: the directory exists. Stop and ask the user for another kebab-case name. Do not add a suffix, and do not reuse the directory.

Run that check before writing a BDR, an ADR, or any file under `.docs/specs/`.

Example: `.docs/specs/register-user/`.

Write in this order:

1. A BDR, when the plan records a business decision that meets the threshold in skill `bdr`.
2. An ADR, when the plan records a decision that is hard to reverse.
3. `spec.md`
4. `plan.md`
5. `tasks.md`

Copy the template named below and replace every placeholder.

Omit each of these when the plan has nothing for it:

- `spec.md`: Business decisions, Out of scope, User stories, Success criteria, Assumptions.
- `plan.md`: Departure, Data model, Interface contract, Migration.
- `tasks.md`: any heading with no tasks.

Every other section is mandatory. When the plan or the repository cannot fill one, ask before writing `tasks.md`.

## Business and architecture decisions

Before planning, list `.docs/bdr/` and `.docs/adr/`. Read in full every record whose Status is not Superseded, Proposed included. Do not filter by relevance. A missing folder has no records.

The records are context, not scope. The confirmed plan stays the only source of scope.

- When the plan explicitly decides to change a record, write a new superseding record and change only the old record's Status.
- When the plan contradicts a record and does not say so, stop and ask the user before writing anything.

To write a BDR or an ADR, read skill `bdr` or `adr` for how.

## spec.md

Copy `spec-template.md` from this skill to `.docs/specs/<feature-name>/spec.md`.

This file is the behavior contract:

- Solution is the user-visible outcome, or what callers still observe, and what the change includes.
- Business decisions lists the path of each BDR the change creates or is constrained by, one per line. It does not list every BDR.
- Each user story has a priority, a plain-language journey, how to test the story on its own, and its acceptance scenarios.
- Out of scope, success criteria, and assumptions are only ones the plan already stated. Success criteria are measurable outcomes.

Scenarios are Gherkin in fenced `gherkin` blocks under their story.

- Include every scenario the story must satisfy: success, alternate paths, and failures.
- Steps are `Given`, `When`, and `Then`, continued with `And` or `But`. One `When` per scenario.
- Scenarios state observable behavior. Do not name classes, modules, transport routes, storage layout, or framework details.
- Use `Scenario` for one case. Use `Scenario Outline` and `Examples` when the same behavior repeats with different data.

Keep frameworks, libraries, module paths, and transport details out of this file.

## plan.md

Copy `plan-template.md` from this skill to `.docs/specs/<feature-name>/plan.md`.

Read the repository before writing this file, and use the paths and boundaries it already uses.

- Summary is the approach the plan decided. Do not restate the spec's solution.
- Commands are the test, end-to-end, and migration commands the project documents. List only those this change uses. If the project documents none for a check, ask before inventing one.
- A departure from a rule the project already has needs the reason and the simpler alternative the plan rejected.
- Each decision records the choice, why, and the rejected alternative, and links an ADR when one exists.
- Data model, interface contract, and migration record only what the plan decided.

A decision may include one short snippet only when the confirmed plan already contains it and prose cannot state a state machine, schema, or type shape as precisely. Note that it came from the plan, and trim it to the decision. Do not copy that snippet into `spec.md` or another section of `plan.md`.

Ask the user about any unknown whose answer would change the spec, the approach, or the task list.

## tasks.md

Copy `tasks-template.md` from this skill to `.docs/specs/<feature-name>/tasks.md`.

Each task is a checkbox:

```markdown
- [ ] T001 [US1] Action in an exact path, verified by [check].
```

- Number tasks `T001` upward in execution order. Each task comes after what it depends on.
- Headings are Setup, then one per story in priority order or per structural decision, then Polish for work that crosses them.
- `[US1]` maps the task to a story in `spec.md`. Only story tasks carry it.
- One task is one session of work. The path is one the plan creates or that already exists. The check is one the plan named, run with a command from `plan.md`.
- Inside a story, order the work the way the plan and the repository build it, then the tests for that story. Include a step only when the plan changes it.

## Consistency

Edit the artifacts until all of these hold:

- Every story has at least one scenario under it. A story task traces to a story. Any other task traces to a decision or to setup or cross-cutting work the plan named.
- When no outcome changes, Solution states what stays true and no scenarios are written.
- Every task adds no scope the spec lacks.
- `spec.md` and every BDR written stay free of implementation detail.
- Nothing written contradicts a non-Superseded BDR or ADR. Every BDR the change creates or is constrained by is listed in `spec.md`.
- A decision snippet stays in that decision.
- `plan.md` matches the repository's structure, and the tasks use those paths.
- Any question that would change the spec, the approach, or the task list is answered.
- No existing directory or file under `.docs/specs/` changed.

Stop after the artifacts. Implement, migrate, or commit only when the user asks.
