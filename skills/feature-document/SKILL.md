---
name: feature-document
description: >-
  Write an isolated feature as a Markdown document under .docs/feature/. Use
  when the user asks for a feature document or to add or change its scenarios.
disable-model-invocation: true
---

# Feature documents

Use this skill only when the user asks for it.

Write one file per feature. The file is a reference for agents. It holds every scenario the feature must satisfy.

`<feature-name>` is kebab-case. The heading inside the file has no number. `.docs/feature/` and `.docs/ADR/` do not share a counter. Do not copy a number from `.docs/ADR/`.

`next-doc.sh` is the file beside this `SKILL.md`. Run it from the project root, the directory that contains `.docs`. Change only the last argument.

```bash
sh "<directory-of-this-SKILL.md>/next-doc.sh" --root .docs/feature --kind file --suffix .md -- "<feature-name>"
```

Read the exit code before using stdout.

- Exit `0`: that single printed path is the file to create. Create a missing `.docs/feature/` and copy `template.md` from this skill into that path. Replace every placeholder.
- Exit `3`: one match. Edit that file and keep its filename, including a legacy unnumbered name. Do not renumber it, and do not add a second file.
- Exit `4`: more than one match. Stop and ask which file to use.
- Exit `1`: report the error and ask. Do not guess a path.
- Exit `2`: report the error and stop. Do not guess a path.

Use the printed path as it is.

The file is Markdown. Each scenario's steps are Gherkin inside a fenced code block.

- The file is one isolated feature. Include every scenario it must satisfy: success, alternate paths, and failures.
- Scenarios state observable behavior. Do not name classes, modules, transport routes, storage layout, or framework details.
- Use `Background` only when every scenario in the file shares the same precondition. Otherwise omit it.
- Use `Scenario` for one case. Use `Scenario Outline` and `Examples` when the same behavior repeats with different data.
- Steps are `Given`, `When`, and `Then`, continued with `And` or `But`. One `When` per scenario.

When the feature changes, edit the one matching file and keep its filename. Do not add a second file for the same feature, and do not put another feature's scenarios in this file.
