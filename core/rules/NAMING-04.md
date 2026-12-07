---
id: NAMING-04
title: One language for the code of each repository
level: recommended
verification: [review]
status: active
---

## Rule

Each repository uses a single language for names in the code, the one agreed with the collaborator. Domain terms without a good translation stay in the business language and are recorded in the glossary.

## Why

Mixing languages forces everyone to remember which language each thing is in, and it creates duplicates such as `cliente` and `customer` for the same concept.

## Example

✅ Good

```
// repository in English
customer.placeOrder(cart)
```

❌ Bad

```
// repository in English
customer.realizarPedido(carrito)
```
