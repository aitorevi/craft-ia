---
id: CHANGES-01
title: Small changes with a single purpose
level: recommended
verification: [review]
status: active
---

## Rule

Each commit and each pull request has a single purpose. Refactorings are kept separate from behavior changes.

## Why

A small change gets a real review; a big one gets approved out of fatigue. Keeping the refactoring separate makes it possible to check that it does not change behavior.

## Example

✅ Good

```
commit 1: Extract the tax calculation (refactoring, no behavior change)
commit 2: Apply the reduced VAT rate to food products
```

❌ Bad

```
commit: Various changes (taxes, renames, a test fix, formatting)
```
