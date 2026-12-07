---
id: TESTING-06
title: A test is never weakened to make it pass
level: mandatory
verification: [review]
status: active
---

## Rule

A test is never deleted, disabled or weakened to make it pass. If the expected behavior has genuinely changed, the test is updated explicitly and the reason is explained in the commit or the pull request.

## Why

A failing test is information, and making it pass by lowering the bar hides the problem. AI assistants are often tempted to do this when they cannot fix the code.

## Example

✅ Good

```
test "applies the discount to returning customers" → fails
→ calculatePrice() is fixed
```

❌ Bad

```
test "applies the discount to returning customers" → fails
→ the test is marked as ignored
→ or expect(price).is(90) becomes expect(price).isNotNull()
```
