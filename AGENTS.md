# Agent instructions

## Where skills live

Create every skill under `skills/<skill-name>/`. Do not put skills at the repository root or in any IDE specify folder. The skills CLI discovers each skill from `skills/<skill-name>/`.

```text
skills/<skill-name>/
  SKILL.md
```

## SKILL.md

`SKILL.md` is the agent's instructions.

`SKILL.md` starts with YAML frontmatter:

- `name` matches the folder name (`skills/<skill-name>/` uses `name: <skill-name>`)
- `description` says what the skill does and when to use it
