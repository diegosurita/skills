---
name: adr
description: >-
  Record an architecture decision as a Markdown ADR under .docs/adr/.
  Use when making, changing or documenting an architecture decision, or when the user asks for an ADR.
---

# Architecture decision records

Write an ADR for a decision that is hard to reverse or that sets a boundary for later work: stack, module split, persistence, or a cross-module contract. Skip small implementation choices, bug fixes, trivially reversible changes and already obvious from existing code. It should not have implementation details, since it can be easily stale.

A decision a domain expert or product owner could make, one that would still hold on another stack, is a business decision. Record it with skill `bdr`, not here. A decision with both sides is split into one ADR and one BDR.

`<decision-name>` is kebab-case. The heading inside the file has no number.

`next-doc.sh` is the file beside this `SKILL.md`. Run it from the project root, the directory that contains `.docs`. Change only the last argument. Do not look for another copy under the project.

```bash
sh "<directory-of-this-SKILL.md>/next-doc.sh" --root .docs/adr --kind file --suffix .md -- "<decision-name>"
```

Read the exit code before using stdout.

- Exit `0`: that single printed path is the file to create. Create a missing `.docs/adr/` and copy `template.md` from this skill into that path. Replace every placeholder.
- Exit `3`: one match. Do not create a second file for that slug.
- Exit `4`: more than one match. Stop and ask which file to use.
- Exit `1`: report the error and ask. Do not guess a path.
- Exit `2`: report the error and stop. Do not guess a path.

Use the printed path as it is.

- The title is a short noun phrase stating the decision (`Use PostgreSQL as the system of record`).
- Status is one of: Proposed, Accepted or Superseded by `.docs/adr/NNNN-<other-decision>.md`. Status is one value for the whole record. When a new ADR file is created, status should be `Proposed`.
- Supersedes lists the path of each ADR this record replaces. Drop the section when it replaces none.
- Related lists the paired BDR for a decision split with `bdr`. Write it only when the record is created. A pairing made later is recorded by the newer record pointing back. Drop the section when there is none.
- Context states the forces in neutral and simple prose.
- Decision is active voice (`We will …`).
- Consequences include what becomes easier and what becomes harder.

When the record contains more than one choice, give each choice the same `###` heading under Context, Decision, and Consequences, in the same order. A heading is a short noun phrase for a choice the record already makes. Under that heading, put only the forces, the decision, and the consequences that belong to that choice. A record with one choice stays prose in those three sections.

Do not rewrite an accepted decision in place. Supersede it with a new ADR and a new slug, and run `next-doc.sh` for that slug. The two records reference each other:

- The new ADR lists the old path under Supersedes.
- The old ADR's Status becomes `Superseded by` the new numbered path.

- The ADR status should be changed to `Accepted` after the implementation related to it is done.

That Status line is the only change to the old ADR. Leave its filename, title, Related, Context, Decision, and Consequences as they are.
