---
id: TESTING-01
title: Every behavior change comes with tests
level: mandatory
verification: [review]
status: active
---

## Rule

If a change adds or modifies behavior, it includes tests that verify it. A change without new or updated tests explains why it does not need them, for example a refactoring already covered by the existing tests.

## Why

Tests are the proof that the behavior is what we expect and that it will stay that way. With AI-generated code they matter even more: AI writes plausible code, not necessarily correct code.

## Example

✅ Good

```
change: apply a discount to returning customers
  + calculatePrice applies the discount if customer.isReturning()
  + test "applies the discount to a returning customer"
  + test "does not apply the discount to a new customer"
```

❌ Bad

```
change: apply a discount to returning customers
  + calculatePrice applies the discount if customer.isReturning()
  (no tests)
```

## Exceptions

Throwaway proofs of concept that are never merged into the main branch.
