---
id: DESIGN-05
title: Side effects are explicit
level: recommended
verification: [review]
status: active
---

## Rule

A function that looks like a query does not change anything. Operations that change data, write to disk, call other services or send messages say so in their name and are kept at the boundaries. Business logic stays free of side effects whenever possible, and creating new data is preferred over modifying existing data.

## Why

A hidden side effect causes bugs that are hard to trace and makes testing harder. Logic without side effects can be tested without setting anything up around it.

## Example

✅ Good

```
total = calculateTotal(order)               // only calculates
discountedOrder = order.withDiscount(10)    // returns a new order
repository.save(discountedOrder)            // the effect is visible
```

❌ Bad

```
total = calculateTotal(order)   // also saves the order and sends an email
```
