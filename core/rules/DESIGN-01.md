---
id: DESIGN-01
title: Small functions with a single responsibility
level: recommended
verification: [linter, review]
status: active
---

## Rule

A function does one thing and works at a single level of abstraction. If describing it needs an "and", it is probably two functions.

## Why

Small functions are easier to understand, test and reuse. Mixing levels of abstraction, such as business rules with formatting or data access details, forces you to read everything to understand one part.

## Example

✅ Good

```
function confirmOrder(order)
  checkStock(order)
  reserveProducts(order)
  notifyConfirmation(order)
```

❌ Bad

```
function confirmOrder(order)
  for each line in order.lines
    stock = database.queryStock(line.product)
    if stock < line.quantity ...
  html = "<p>Order " + order.id + " confirmed</p>"
  mail.send(order.customer.email, html)
```
