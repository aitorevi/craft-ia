---
id: TESTING-04
title: Tests are deterministic and independent
level: recommended
verification: [test, review]
status: active
---

## Rule

A test always gives the same result. It does not depend on execution order, on other tests, on the current date or time, on random values or on real external services.

## Why

A test that fails only sometimes stops being trusted and ends up ignored. Hidden dependencies (the clock, the network, shared data) are the usual cause.

## Example

✅ Good

```
clock = fixedClock("2026-01-15 10:00")
service = InvoiceService(clock)
expect(service.dueDate(invoice)).is("2026-02-14")
```

❌ Bad

```
service = InvoiceService()            // uses the real time
expect(service.dueDate(invoice)).is(today() + 30 days)
```

## Exceptions

Integration or end-to-end tests that need real services. They are kept separate from unit tests and labeled as such.
