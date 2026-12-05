---
name: feature
description: >-
  Write an isolated feature as a Markdown file under .docs/feature/. Use
  when the user asks for a feature or to add or change its scenarios.
---

# Features

Write one file per feature. The file is a reference for agents. It holds every scenario the feature must satisfy.

`<feature-name>` is kebab-case. The heading inside the file has no number.

When creating a new feature file, follow the steps bellow.

1. Copy the template using the feature name defined.

```bash
mv "<directory-of-this-SKILL.md>/template.md" ".docs/feature/<feature-name>.md"
```

2. Then replace the sections from the copied feature markdown file.

The file is Markdown. Each scenario's steps are Gherkin inside a fenced code block.

- The file is one isolated feature. Include every scenario it must satisfy: success, alternate paths, and failures.
- Scenarios state observable behavior. Do not name classes, modules, transport routes, storage layout, or framework details.
- Use `Background` only when every scenario in the file shares the same precondition. Otherwise omit it.
- Use `Scenario` for one case. Use `Scenario Outline` and `Examples` when the same behavior repeats with different data.
- Steps are `Given`, `When`, and `Then`, continued with `And` or `But`. One `When` per scenario.

When the feature changes, edit the one matching file and keep its filename. Do not add a second file for the same feature, and do not put another feature's scenarios in this file.
