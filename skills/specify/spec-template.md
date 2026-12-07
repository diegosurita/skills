# [Feature name]

## Solution

[The outcome users or callers observe, and what this change includes.]

## Business decisions

- [`.docs/bdr/<file>.md`]

## Out of scope

- [Exclusion.]

## User stories

### US1 - [Title] (P1)

[Journey.]

**Independent test**: [How to test this story alone.]

**Scenarios**:

```gherkin
Scenario: [Outcome in a short clause]
  Given [context for this scenario]
  When [the single action]
  Then [observable outcome]
```

```gherkin
Scenario Outline: [Repeated behavior]
  Given [context with <placeholder>]
  When [action with <placeholder>]
  Then [outcome with <placeholder>]

  Examples:
    | placeholder |
    | :---: |
    | value |
```

## Success criteria

- [Measurable outcome.]

## Assumptions

- [Assumption.]
