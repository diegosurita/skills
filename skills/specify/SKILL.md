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

## Source of scope

The confirmed plan in the conversation is the only source of scope. Read that plan, and read its plan file when the conversation points at one.

Carry into the artifacts only what that plan decided. When a mandatory section cannot be filled from the plan or the repo, ask before writing `tasks.md`.

## Which plan this is

The sections below write one isolated feature whose outcome for a user or caller changes.

Before writing artifacts, read `references/outcome-branches.md` beside this `SKILL.md` when any of these is true:

- The plan states no new or changed outcome for a user or caller.
- The plan changes some outcomes and leaves others untouched.
- The plan covers more than one isolated feature.

Where that file differs from this one, follow that file.

When you cannot tell whether a caller-visible outcome changes, ask before writing `tasks.md`.

## History

`.docs/specs/` is the history of changes to the project. Never edit, rename, or delete an existing directory or file under it. Every confirmed plan becomes a new `.docs/specs/NNNN-<feature-name>/` directory, even when an earlier directory has the same feature name.

Outside `.docs/specs/`, specify may change existing files only in two ways:

- Edit an existing feature document under `.docs/feature/`.
- Change only the Status of an ADR that a new ADR supersedes. `references/adr.md` describes that.

## Paths

`<feature-name>` is the plan title in kebab-case.

`next-doc.sh` is the file beside this `SKILL.md`. Run it from the project root, the directory that contains `.docs`. `.docs/specs/`, `.docs/feature/`, and `.docs/ADR/` do not share a counter. Do not copy a number from another of those directories.

For the specs directory, pass `--new`. It skips name matching and always prints the next numbered path:

```bash
sh "<directory-of-this-SKILL.md>/next-doc.sh" --root .docs/specs --kind dir --new -- "<feature-name>"
```

Read the exit code before using stdout.

- Exit `0`: that single printed path is the directory to create. Create a missing parent. The number in the path is the next number.
- Exit `1`: report the error and ask. Do not guess a path.
- Exit `2`: report the error and stop. Do not guess a path.

Use the printed path as it is.

Run that command before writing a feature document, an ADR, or any file under `.docs/specs/`.

A feature file uses `--root .docs/feature --kind file --suffix .md` and the feature slug. An ADR uses `--root .docs/ADR --kind file --suffix .md` and the decision slug. Neither passes `--new`.

```
.docs/specs/NNNN-<feature-name>/
  spec.md
  plan.md
  tasks.md
```

`NNNN-<feature-name>` is the directory the script prints. Example: `.docs/specs/0001-register-user/`.

Write in this order:

1. The feature document, when the plan changes an outcome for a user or caller.
2. An ADR, when the plan records a decision that is hard to reverse.
3. `spec.md`
4. `plan.md`
5. `tasks.md`

Copy the template named below and replace every placeholder. Drop a conditional section the plan leaves empty.

## Feature document

When the plan changes an outcome for a user or caller, run `next-doc.sh` for `.docs/feature` and the feature slug. The heading inside the file has no number.

- Exit `0`: create that file. Copy `template.md` from the `feature-document` skill into it and replace every placeholder.
- Exit `3`: edit that file and keep its filename, including a legacy unnumbered name. Do not renumber it.
- Exit `4`: stop and ask which file to use.
- Exit `1`: report the error and ask. Do not guess a path.
- Exit `2`: report the error and stop. Do not guess a path.

Use the printed path as it is.

The file is Markdown. Each scenario's steps are Gherkin inside a fenced code block.

- The file is one isolated feature. Include every scenario it must satisfy: success, alternate paths, and failures.
- Scenarios state observable behavior. Do not name classes, modules, transport routes, storage layout, or framework details.
- Use `Background` only when every scenario in the file shares the same precondition. Otherwise omit it.
- Use `Scenario` for one case. Use `Scenario Outline` and `Examples` when the same behavior repeats with different data.
- Steps are `Given`, `When`, and `Then`, continued with `And` or `But`. One `When` per scenario.

`spec.md` cites that file by scenario name. Leave the scenario text in the feature document.

Do not add a second file for the same feature, and do not put another feature's scenarios in this file.

## Architecture decisions

Read `references/adr.md` beside this `SKILL.md` when the plan records a decision that is hard to reverse: stack, module split, persistence, or a cross-module contract. Follow that file. Link the ADR from `plan.md`. Leave the ADR body in its own file. An ordinary implementation choice stays in `plan.md` and gets no ADR. This still holds when the plan changes no caller-visible outcome.

## spec.md

Copy `spec-template.md` from this skill to `.docs/specs/NNNN-<feature-name>/spec.md`.

This file is the behavior contract:

- Problem appears only when the plan stated the pain without module paths, class names, or framework detail. Otherwise omit it. Do not invent a problem, and do not ask solely to fill that section.
- Solution, scope, and out of scope come from the plan. Solution is the user-visible outcome, or what callers still observe.
- Each user story has a priority, why that priority, and how to test the story on its own. The story names the feature-document scenarios that prove it.
- Each functional requirement takes the next id, starting at `FR-001`, states one behavior with MUST, and points at the story and scenarios that test it. Omit requirements when the spec has no stories.
- Key entities are domain concepts and relationships. Include them only when the plan has data.
- Success criteria are measurable outcomes the plan already stated.
- Assumptions are ones the plan already stated.

Keep frameworks, libraries, module paths, and transport details out of this file and out of the feature document.

## plan.md

Copy `plan-template.md` from this skill to `.docs/specs/NNNN-<feature-name>/plan.md`.

Read the repository before filling technical context and structure. Record the language, storage, tests, and environment this change uses, and the paths and boundaries that repository already uses.

Record the approach the plan decided. Link `spec.md` instead of restating its solution. Name the areas this change touches. A departure from a rule the project already has needs the reason and the simpler alternative the plan rejected. Each decision records the choice, why, and the rejected alternative, and links an ADR when one exists.

A decision may include one short snippet only when the confirmed plan already contains it and prose cannot state a state machine, schema, or type shape as precisely. Note that it came from the plan, and trim it to the decision. Do not copy that snippet into `spec.md`, the feature document, or another section of `plan.md`.

Use the data model, interface contract, migration, and risks sections only for what the plan decided. An open question belongs here only when it leaves the spec, the approach, and the task list unchanged. Ask the user when an answer would change any of those.

## tasks.md

Copy `tasks-template.md` from this skill to `.docs/specs/NNNN-<feature-name>/tasks.md`.

Each task is a checkbox:

```markdown
- [ ] T001 [P] [US1] Action in an exact path, and the check that proves it.
```

- Number tasks `T001` upward in execution order.
- `[P]` marks a task that touches a different file and waits on nothing. Omit it otherwise.
- `[US1]` maps the task to a story in `spec.md`. Setup, foundational tasks, and tasks for a structural decision omit the story label.
- One task is one session of work. The path is one the plan creates or that already exists. The check is one the plan named.
- Phases run setup, then foundational work that blocks every story, then one phase per story from P1 onward, then polish. Drop foundational or polish when the plan has no such work.
- Inside a story, order the work the way the plan and the repository build it, then the tests for that story. Include a step only when the plan changes it. Verify story tests with the test command the project documents. Verify an end-to-end flow the plan includes with the project's end-to-end command. If the project documents no command, ask before inventing one.

## Consistency

Edit the artifacts until all of these hold:

- Every story has at least one scenario in a feature document, and every functional requirement points at a story. A story task traces to a story. A structural task traces to the decision or to foundational work the plan named.
- Every task adds no scope the spec lacks.
- The feature document and `spec.md` stay free of implementation detail.
- A decision snippet stays in that decision.
- `plan.md` matches the repository's structure, and the tasks use those paths.
- Any question that would change the spec, the approach, or the task list is answered.
- No existing directory or file under `.docs/specs/` changed.

Stop after the artifacts. Implement, migrate, or commit only when the user asks.
