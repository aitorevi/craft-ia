---
id: ERRORS-02
title: Expected errors are part of the contract
level: recommended
verification: [review]
status: active
---

## Rule

There are two kinds of errors:

- **Expected** errors (a failed validation, a resource that does not exist, a business rule that prevents the operation) are declared in the operation's contract, and callers must handle them.
- **Unexpected** errors (a network failure, a programming error) propagate up to a point that knows how to handle them.

The specific mechanism (result types, exceptions, error codes) is decided by each stack pack.

## Why

Treating an expected error as unexpected hides the normal business flow. Treating an unexpected error as expected hides a real failure.

## Example

✅ Good

```
function confirmOrder(order) -> Result<ConfirmedOrder, OutOfStock | EmptyOrder>
```

❌ Bad

```
function confirmOrder(order) -> ConfirmedOrder
  // can fail when there is no stock, but the contract does not say so
```
