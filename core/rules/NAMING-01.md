---
id: NAMING-01
title: Names use the domain language
level: recommended
verification: [review]
status: active
---

## Rule

Classes, functions and variables use the business terms listed in the collaborator's glossary. Each concept has a single name throughout the code, and it is the one the business uses.

## Why

When code and business speak the same language, requirements need no translation and misunderstandings surface earlier. For the AI, the glossary keeps it from inventing synonyms.

## Example

✅ Good

```
// the business talks about "delivery notes"
deliveryNote = generateDeliveryNote(order)
```

❌ Bad

```
doc = createShippingDoc(order)
// and elsewhere in the code: dispatchNote, shipment, deliveryNote2
```
