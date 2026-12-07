# Skills

This repository stores the AI agent skills I use in my daily development workflow. Install them with the [skills CLI](https://github.com/vercel-labs/skills). That CLI needs Node.js 22.20 or later.

## Install

List the skills in this repository:

```bash
npx skills add diegosurita/skills --list
```

Install every skill into the current project:

```bash
npx skills add diegosurita/skills --skill '*'
```

From the project that installed them, update with:

```bash
npx skills update
```

## How to use

There are two types of skills in this repository, **user-invoked** and **agent-invoked**.
I use the **user-invoked** skills in the following order: `/specify` -> `/implement`.

### User-Invoked
- `specify`: Create spec-driven development artifacts after a plan session with a frontier model.
- `implement`: Implemen the spec artifacts generate, after a review.

### Agent-Invoked
- `adr`: Record an architecture decision as a Markdown ADR under `.docs/adr/` folder.
- `feature`: Write one Markdown file per individual feature under `.docs/feature/` folder.
- `summary`: Summarize the current change for the user: what changed and why, the tests, and the review outcome.
- `tdd`: A test-driven development skill used in the implementation process.