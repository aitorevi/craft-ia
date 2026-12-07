---
id: CHANGES-02
title: Commit messages explain what and why
level: recommended
verification: [linter, review]
status: active
---

## Rule

A commit message summarizes what changes and, when it is not obvious, why. It follows the format and language agreed with the collaborator.

## Why

History is the documentation of why the code is the way it is. A message like "fixes" helps nobody six months later.

## Example

✅ Good

```
Retry sending invoices rejected by timeout

The provider returns occasional timeouts at peak hours, and
invoices were left unsent until the next day.
```

❌ Bad

```
fix
changes
wip
```
