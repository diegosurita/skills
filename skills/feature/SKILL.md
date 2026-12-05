---
name: feature
description: >-
  Write one Markdown file per individual feature under .docs/feature/. Use
  when the user asks for features or to add or change scenarios.
---

# Features

Write one file per feature. The file is a reference for agents. It holds every scenario the feature must satisfy.

## One feature

A feature is one action an actor takes toward one outcome. Every scenario in its file has that action as its `When`.

Success, alternate paths, validation failures, and permission denials of that action are scenarios in its file, not separate features. When two requests need different actions, they are two features.

A rule several features share, such as who may act, is repeated in each file it applies to. Do not write a shared file, and do not reference one feature from another.

## Paths

The path is `.docs/feature/<entity>/<verb>-<object>.md`, all kebab-case. The heading inside the file has no number.

- `<entity>` is the singular domain noun whose state the action changes, or the one it reads when it changes none. When no entity fits, use the domain concept the action acts on (`log-in` goes in `session/`). An action across entities goes with the one whose state changes (`add-product-to-cart` goes in `cart/`).
- `<verb>-<object>` names the action, verb first. The object is singular for an action on one item and plural for an action on a collection.

Example: "manage products" becomes five features.

```text
.docs/feature/product/
  create-product.md
  list-products.md
  view-product.md
  update-product.md
  delete-product.md
```

"Reject a duplicate SKU" is a scenario in `create-product.md`, not a feature.

## Confirm the split

When a request breaks into more than one feature, propose the split before writing any file. Give one line per file: its path, `new` or `edit`, and one sentence of scope. Revise the split until the user approves it.

Write a single feature without asking. Skip the confirmation when a confirmed plan already names the feature files.

## Create a feature

1. Check that the file does not exist yet.

```bash
[ ! -e ".docs/feature/<entity>/<verb>-<object>.md" ]
```

- Exit `0`: create the folder and copy the template.

```bash
mkdir -p ".docs/feature/<entity>"
cp "<directory-of-this-SKILL.md>/template.md" ".docs/feature/<entity>/<verb>-<object>.md"
```

- Exit `1`: the feature exists. Edit that file instead.

2. Replace the sections of the copied file.

The file is Markdown. Each scenario's steps are Gherkin inside a fenced code block.

- The file is one isolated feature. Include every scenario it must satisfy: success, alternate paths, and failures.
- Scenarios state observable behavior. Do not name classes, modules, transport routes, storage layout, or framework details.
- Use `Background` only when every scenario in the file shares the same precondition. Otherwise omit it.
- Use `Scenario` for one case. Use `Scenario Outline` and `Examples` when the same behavior repeats with different data.
- Steps are `Given`, `When`, and `Then`, continued with `And` or `But`. One `When` per scenario.

## Change a feature

When the feature changes, edit the one matching file and keep its path. Do not add a second file for the same feature, and do not put another feature's scenarios in this file.
