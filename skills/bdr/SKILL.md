---
name: bdr
description: >-
  Record a business decision as a Markdown BDR under .docs/bdr/.
  Use when making, changing or documenting a business rule, policy, scope or permission decision, or when the user asks for a BDR.
---

# Business decision records

A BDR holds a decision a domain expert or product owner could make, and that would still hold if the system were rebuilt on another stack: rules, policies, scope, permissions, exclusions. How the system is built goes in an ADR (skill `adr`).

A BDR names no framework, library, module, storage, transport or architectural / infrasctructure related.

A decision with both sides is split into one BDR and one ADR. Neither carries the other's content. Each lists the other under Related.

Write a BDR for a rule or policy a later change could plausibly contradict: non-obvious, spanning more than one story or area, or costly to reverse once users rely on it. Skip rules obvious from the request, detail that belongs in one story's acceptance scenarios, and restating an existing BDR.

`<decision-name>` is kebab-case. The heading inside the file has no number.

`next-doc.sh` is the file beside this `SKILL.md`. Run it from the project root, the directory that contains `.docs`. Change only the last argument. Do not look for another copy under the project.

```bash
sh "<directory-of-this-SKILL.md>/next-doc.sh" --root .docs/bdr --kind file --suffix .md -- "<decision-name>"
```

Read the exit code before using stdout.

- Exit `0`: that single printed path is the file to create. Create a missing `.docs/bdr/` and copy `template.md` from this skill into that path. Replace every placeholder.
- Exit `3`: one match. Do not create a second file for that slug.
- Exit `4`: more than one match. Stop and ask which file to use.
- Exit `1`: report the error and ask. Do not guess a path.
- Exit `2`: report the error and stop. Do not guess a path.

Use the printed path as it is.

- The title is a short noun phrase stating the decision (`Refund requests expire after 30 days`).
- Status is one of: Proposed, Accepted or Superseded by `.docs/bdr/NNNN-<other-decision>.md`. Status is one value for the whole record. When a new BDR file is created, status should be `Proposed`.
- Supersedes lists the path of each BDR this record replaces. Drop the section when it replaces none.
- Related lists the paired record of the other kind, such as the ADR that carries out this decision. Write it only when the record is created. A pairing made later is recorded by the newer record pointing back. Drop the section when there is none.
- Context states the forces in neutral and simple prose.
- Decision is active voice (`We will …`).
- Consequences include what becomes easier and what becomes harder for users, the business, and operations.

When the record contains more than one choice, give each choice the same `###` heading under Context, Decision, and Consequences, in the same order. A heading is a short noun phrase for a choice the record already makes. Under that heading, put only the forces, the decision, and the consequences that belong to that choice. A record with one choice stays prose in those three sections.

Do not rewrite an accepted decision in place. Supersede it with a new BDR and a new slug, and run `next-doc.sh` for that slug. The two records reference each other:

- The new BDR lists the old path under Supersedes.
- The old BDR's Status becomes `Superseded by` the new numbered path.

That Status line is the only change to the old BDR. Leave its filename, title, Related, Context, Decision, and Consequences as they are.

The BDR status should be changed to `Accepted` after the implementation related to it is done.
