# feature

Write an isolated feature as a Markdown file under `.docs/feature/`.

## Purpose

Record every scenario a feature must satisfy, as Gherkin, so agents can use the file as the behavior reference.

## How to use

Invoke `/feature` to write a feature, or to add or change its scenarios. The agent copies `template.md` to `.docs/feature/NNNN-<feature-name>.md` and fills it in.

## Install

```bash
npx skills add diegosurita/skills --skill feature
```
