---
id: TESTING-05
title: Fixing a bug starts with a test that reproduces it
level: recommended
verification: [review]
status: active
---

## Rule

Before fixing a bug, write a test that fails because of it. The fix is done when that test passes.

## Why

It proves that the bug is understood, that the fix solves it and that, if it ever comes back, someone will notice.

## Example

✅ Good

```
1. test "does not charge twice when retrying the payment"  → fails
2. fix retryPayment()
3. the test passes
```

❌ Bad

```
1. fix retryPayment()
2. "I tested it manually and it works now"
```
