---
id: DESIGN-03
title: Each business rule lives in one place
level: recommended
verification: [review]
status: active
---

## Rule

A business rule is implemented only once. Two pieces of code that look alike but represent different rules are not merged just because they look alike.

## Why

If a rule is duplicated, changing it means finding every copy, and missing one is enough to introduce a bug. Merging code that only looks alike by coincidence couples things that will evolve separately.

## Example

✅ Good

```
policy = DiscountPolicy()
storePrice = policy.apply(customer, amount)
appPrice   = policy.apply(customer, amount)
```

❌ Bad

```
// in the store
if customer.orders > 5 then amount * 0.9
// in the app
if customer.orders >= 5 then amount * 0.9   // they no longer match
```
