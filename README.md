# Skills

This repository stores the AI agent skills I use in my daily development workflow. Install them with the [skills CLI](https://github.com/vercel-labs/skills). That CLI needs Node.js 22.20 or later.

## Install

List the skills in this repository:

```bash
npx skills add diegosurita/skills --list
```

Install every skill into the current project. The CLI asks which agents to install them for:

```bash
npx skills add diegosurita/skills --skill '*'
```

Install them for every project on this machine:

```bash
npx skills add diegosurita/skills --skill '*' -g
```

The CLI installs only the skills named on the command. When a skill depends on another skill, install that skill too, or install the whole repository.

- `specify` also needs `feature` and `adr`
- `implement` also needs `tdd`, `review`, and `summary`
- `feature`, `adr`, `review`, `summary`, and `tdd` stand alone

```bash
npx skills add diegosurita/skills --skill specify --skill feature --skill adr
npx skills add diegosurita/skills --skill implement --skill tdd --skill review --skill summary
```

From the project that installed them, update with:

```bash
npx skills update
```
