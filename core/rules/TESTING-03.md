---
id: TESTING-03
title: Each test verifies a single behavior
level: recommended
verification: [review]
status: active
---

## Rule

Each test checks one behavior and clearly separates three parts: arrange, act and assert. There is only one action per test.

## Why

A test that covers several behaviors can fail for several reasons and does not say which one. The three-part structure lets anyone, human or AI, understand the test at a glance.

## Example

✅ Good

```
test "rejects the order when there is no stock"
  // arrange
  order = orderWith(productWithoutStock())
  // act
  result = confirmOrder(order)
  // assert
  expect(result).isError(OutOfStock)
```

❌ Bad

```
test "orders"
  result1 = confirmOrder(validOrder())
  expect(result1).isSuccess()
  result2 = confirmOrder(orderWithoutStock())
  expect(result2).isError()
  expect(sendInvoice(result1)).isSuccess()
```
