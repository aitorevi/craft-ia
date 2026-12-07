---
id: TESTING-02
title: Test names describe behavior and condition
level: recommended
verification: [linter, review]
status: active
---

## Rule

A test name states the expected behavior and the condition under which it happens, in domain language. It does not name the method under test or any technical detail. The exact format (separators, prefixes) is set by each stack pack.

## Why

When a test fails, its name is the first thing anyone reads: it should explain what stopped working without opening the code. Test names are also the living documentation of the behavior.

## Example

✅ Good

```
test "rejects the order when there is no stock"
test "applies the discount to returning customers"
```

❌ Bad

```
test "testConfirm"
test "calculatePrice returns value"
test "test2"
```
