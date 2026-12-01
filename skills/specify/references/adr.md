# Architecture decision record

Use this when the plan records a decision that is hard to reverse. Run `next-doc.sh` for `.docs/ADR` and the decision slug, as `SKILL.md` describes. The heading inside the file has no number.

- Exit `0`: create that file. Copy `template.md` from the `manage-adr` skill into it and replace every placeholder.
- Exit `3`: do not create a second file for that slug. Link the printed path from `plan.md`.
- Exit `4`: stop and ask which file to use.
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
