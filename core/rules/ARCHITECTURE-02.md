---
id: ARCHITECTURE-02
title: External dependencies sit behind our own interfaces
level: recommended
verification: [test, review]
status: active
---

## Rule

External services, third-party libraries and other systems' APIs are used through an interface we define, named in domain terms. Third-party types never leave their adapter.

## Why

A change in the third party only affects its adapter, and in tests it can be replaced with a controlled version.

## Example

✅ Good

```
interface PaymentGateway
  charge(amount, card) -> Result<Payment, PaymentDeclined>

adapter ProviderXPaymentGateway implements PaymentGateway
```

❌ Bad

```
// inside the use case
response = providerXSdk.createCharge({ amount_cents: ... })
if response.status == "declined" ...
```
