---
name: implement
description: >-
  Implement a named spec.
  Use only when the user asks to implement a spec, execute tasks.md, or
  build the change in a .docs/specs/ directory.
disable-model-invocation: true
---

# Implement

Use this skill only when the user asks for it.

Orchestrate the implementation. Do not implement a task and do not review the diff. Each task, each fix, and each review runs in a new subagent. Do not resume a subagent, and do not reuse an agent id. After a positive verdict, write the summary yourself.

## Spec name

The user names the spec. If the message does not name it, ask for the name and wait. Do not infer it from open files or git status.

`resolve-spec.sh` is the file beside this `SKILL.md`. Run it from the project root, the directory that contains `.docs`. Change only the last argument, which is the spec name the user wrote. Do not look for another copy under the project.

```bash
sh "<directory-of-this-SKILL.md>/resolve-spec.sh" -- "<name>"
```

Read the exit code before using stdout.

- Exit `0`: that single printed path is the spec directory for every later read and for the review prompt.
- Exit `1` or `2`: report the error and stop.

## Read the artifacts

Read these before the first task. `<spec-dir>` is the resolved spec directory:

- `<spec-dir>/spec.md`
- `<spec-dir>/plan.md`
- `<spec-dir>/tasks.md`
- Every BDR cited by `spec.md`
- Every ADR linked from `plan.md`

Take unchecked tasks from `tasks.md` from top to bottom. Skip tasks already marked `[x]`.

## One subagent per task

Before start, always ask the user if the subagents will be launched using the current model or if the user wants to name the models used by implementation and review tasks.

For each unchecked task, launch a new subagent as confirmed by the user and wait until it finishes. Do not set `resume`.

A subagent does not inherit this conversation, so the prompt is the whole assignment. Include only what that task needs:

- The task id and its text, including the paths it may change.
- The check, and the command that runs it. Take it from the Commands section of `plan.md`: the test command, the end-to-end command when the check is an end-to-end flow, or the migration command when the task is a migration. Without that section, use the command the project documents. Name it in the prompt. If neither names one, ask before inventing one.
- The story's independent test and its scenarios from `spec.md`, quoted, only when the task line does not already state the behavior the check must prove. Include no other story.
- The interface operation, data-model fields, migration step, boundary, or decision this task implements, quoted from `plan.md`, only when the task would be wrong without it. Leave out the rest of the plan, and any BDR or ADR that does not constrain this task.

The assignment tells the subagent to implement only that task, to follow the `tdd` skill, and to read its `SKILL.md` before writing a test. The assignment also states how that skill applies here:

- The test for each red and green step runs through the command in the assignment. Red means it fails for the reason the task describes.
- The review stage that skill leaves refactoring to is the `review` step below. The subagent does not invoke a review skill.
- The BDRs and ADRs to respect are the ones quoted in the assignment.

Name the test file in the assignment when the plan or a later task names one for that story. A later task that only adds that test file extends the tests still missing and runs them. It does not duplicate tests already added. A task that only adds tests for behavior already built, and a scaffold task with nothing to assert, skip the tdd step and say so in the return.

The subagent reads and edits the code at the paths the assignment names, and follows the structure of that code. It does not open `spec.md`, `plan.md`, BDRs, or ADRs. It does not take work from other lines in `tasks.md`. It marks only that task `[x]` after the check passes. It returns the files changed, the command, and the result.

Start the next task only after that return. If the check failed, launch a new subagent for the same task with that same assignment plus the failure. Do not add the plan. Do not resume the subagent that failed.

## Review

After the last task, launch a new subagent. Do not resume an implementation subagent. The prompt tells it to follow the `review` skill and read its `SKILL.md`, and names the resolved spec directory. It does not edit code. It returns the verdict, the findings, and the tests.

A positive result is **Approve** or **Approve with comments**. **Request changes** is not positive. Non-blocking notes do not start another implementation.

## Adjust

When the verdict is **Request changes**, launch one new subagent per blocking finding, in the order the review listed them. The prompt is that finding — file, line, subject, why, and the direction when the review gave one — the same instruction to follow the `tdd` skill, with that finding as the task scope and seam, and the command. Leave out the plan, the spec, and the other findings. Do not resume the reviewer or any earlier implementer.

Then launch a new review subagent the same way. Repeat until the verdict is positive.

If a new review returns a blocking finding that the previous adjustment already claimed to fix, stop and report that finding to the user.

## Summary

On a positive verdict, first set the Status to `Accepted` on every BDR cited by `spec.md` and every ADR linked from `plan.md` whose Status is `Proposed`. Do this yourself and do not launch a subagent. Change nothing else in those files. Leave records cited by no spec as they are.

Then follow the `summary` skill. Read its `SKILL.md` yourself and do not launch a subagent. Give it the resolved spec directory, the test commands and results from the task returns and the final review, the final verdict and non-blocking findings, and the paths of the records you accepted. Do not summarize after the early stop in Adjust.

## Report

On a positive verdict, the report is the summary. On the early stop, report the repeated finding, the tasks completed, and the tests run. Do not commit unless the user asks.
