# Other plans

Follow the section that matches the plan. Where it differs from `SKILL.md`, follow this file. The rest of `SKILL.md` still applies, including paths, `plan.md`, and the task checkbox format.

## No caller-visible change

The plan states no new or changed outcome for a user or caller.

Skip the feature document.

`spec.md` has Solution, Scope, Out of scope, and Success criteria. Include Assumptions and Key entities only when the plan already has them. Omit user stories, `FR-` requirements, and an Invariant section. A structural force such as a module split stays in `plan.md`.

In `tasks.md`, omit `[USn]`. After setup, and after foundational work when something blocks the decision, use one phase named for the decision. Then polish only when the plan has cross-cutting work.

Consistency: Solution states what stays true, no feature document is cited, and every task traces to the decision or to foundational work the plan named.

## Some outcomes change

The plan changes some outcomes and leaves others untouched.

Write user stories only for the outcomes that change.

Story tasks keep `[USn]` and their story phases. Structural tasks that block every story stay in foundational work and omit `[USn]`. Structural tasks that block no story sit in one phase named for the decision, after the story phases and before polish.

## More than one feature

The plan covers more than one isolated feature.

Write one feature document per feature whose outcome changes. Run `next-doc.sh` once per feature, with that feature's kebab slug. The specs directory name stays `NNNN-` plus the plan title. `spec.md` cites every feature document.
