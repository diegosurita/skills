---
name: manage-adr
description: >-
  Record an architecture decision as a Markdown ADR under .docs/ADR/ using
  Michael Nygard's template. Use when making or documenting an architecture
  decision, or when the user asks for an ADR.
disable-model-invocation: true
---

# Architecture decision records

Use this skill only when the user asks for it.

Write an ADR for a decision that is hard to reverse or that sets a boundary for later work: stack, module split, persistence, or a cross-module contract. Skip small implementation choices.

`<decision-name>` is kebab-case. The heading inside the file has no number. `.docs/ADR/` and `.docs/feature/` do not share a counter. Do not copy a number from `.docs/feature/`.

`next-doc.sh` is the file beside this `SKILL.md`. Run it from the project root, the directory that contains `.docs`. Change only the last argument.

```bash
sh "<directory-of-this-SKILL.md>/next-doc.sh" --root .docs/ADR --kind file --suffix .md -- "<decision-name>"
```

Read the exit code before using stdout.

- Exit `0`: that single printed path is the file to create. Create a missing `.docs/ADR/` and copy `template.md` from this skill into that path. Replace every placeholder.
- Exit `3`: one match. Do not create a second file for that slug.
- Exit `4`: more than one match. Stop and ask which file to use.
- Exit `1`: report the error and ask. Do not guess a path.
- Exit `2`: report the error and stop. Do not guess a path.

Use the printed path as it is.

- The title is a short noun phrase stating the decision (`Use PostgreSQL as the system of record`).
- Status is one of: Proposed, Accepted, Rejected, Deprecated, Superseded by `.docs/ADR/NNNN-<other-decision>.md`. Status is one value for the whole record.
- Supersedes lists the path of each ADR this record replaces. Drop the section when it replaces none.
- Context states the forces in neutral prose.
- Decision is active voice (`We will …`).
- Consequences include what becomes easier and what becomes harder.

When the record contains more than one choice, give each choice the same `###` heading under Context, Decision, and Consequences, in the same order. A heading is a short noun phrase for a choice the record already makes. Under that heading, put only the forces, the decision, and the consequences that belong to that choice. A record with one choice stays prose in those three sections.

Do not rewrite an accepted decision in place. Supersede it with a new ADR and a new slug, and run `next-doc.sh` for that slug. The two records reference each other:

- The new ADR lists the old path under Supersedes.
- The old ADR's Status becomes `Superseded by` the new numbered path.

That Status line is the only change to the old ADR. Leave its filename, title, Context, Decision, and Consequences as they are.
