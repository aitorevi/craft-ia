---
id: SECURITY-03
title: Logs and errors do not expose sensitive data
level: mandatory
verification: [review]
status: active
---

## Rule

Logs, error messages and stack traces do not include personal data, payment data or secrets: log identifiers, not contents. Errors shown to users do not reveal internal details.

## Why

Logs get copied, shared and kept for years with less protection than the database. And internal details in an error give an attacker clues.

## Example

✅ Good

```
log("Payment declined", orderId: 123)
the user sees: "The payment could not be completed"
```

❌ Bad

```
log("Payment declined", card: customer.cardNumber, email: customer.email)
the user sees: "Error in PaymentService line 87: timeout connecting to 10.0.3.4"
```
