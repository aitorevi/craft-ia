---
id: ARCHITECTURE-01
title: The domain does not depend on infrastructure
level: recommended
verification: [test, review]
status: active
---

## Rule

Business logic knows nothing about databases, frameworks, network protocols or user interfaces. Dependencies point toward the domain: infrastructure depends on the domain, never the other way around.

## Why

This way business logic can be tested without infrastructure, and technology can change without touching the business rules.

## Example

✅ Good

```
domain/          Order, ConfirmOrder, interface OrderRepository
infrastructure/  DatabaseOrderRepository implements OrderRepository
```

❌ Bad

```
domain/Order
  imports databaseClient
  function save() -> databaseClient.insert(...)
```

## Exceptions

Legacy code where this is not feasible in the short term. New code follows the rule, and existing code is adapted when it is touched.
