---
id: CHANGES-04
title: A pull request explains what, why and how it was tested
level: recommended
verification: [review]
status: active
---

## Rule

A pull request description says what changes, why, and how it was tested, and it links the task or story it comes from.

## Why

Reviewers need context to review well. Without it, the review stays at the level of style.

## Example

✅ Good

```
What: apply the reduced VAT rate to food products.
Why: regulatory change in January (task #123).
How it was tested: calculation tests for each product type
and a manual test of a mixed order.
```

❌ Bad

```
The VAT thing
```
