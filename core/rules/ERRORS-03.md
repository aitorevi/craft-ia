---
id: ERRORS-03
title: Errors are propagated with context
level: recommended
verification: [review]
status: active
---

## Rule

When propagating an error, add what was being attempted and which identifiers were involved, and keep the original cause. The context never includes sensitive data (see SECURITY-03).

## Why

A bare "connection error" does not say which operation failed or on which data. Losing the original cause means having to reproduce the error to understand it.

## Example

✅ Good

```
raise InvoiceSendFailed(invoiceId: 123, cause: originalError)
```

❌ Bad

```
raise Error("Something went wrong")
```
