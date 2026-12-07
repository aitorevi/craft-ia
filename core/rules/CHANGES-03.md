---
id: CHANGES-03
title: Nothing is merged while failing
level: mandatory
verification: [test, linter]
status: active
---

## Rule

Before a change is merged into the main branch, the code builds, all tests pass and static analysis reports no errors. Continuous integration checks this, not good faith.

## Why

A failing main branch blocks the whole team and hides new failures behind the one that was already there.

## Example

✅ Good

```
pull request → continuous integration: build ✔ tests ✔ analysis ✔ → merged
```

❌ Bad

```
pull request → tests ✘ → "it fails because of something that isn't mine, I'll merge anyway"
```
