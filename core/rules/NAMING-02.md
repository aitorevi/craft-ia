---
id: NAMING-02
title: Names reveal intent
level: recommended
verification: [review]
status: active
---

## Rule

A name says what something is or does without having to read its implementation. No abbreviations, no single letters (except in very short loops) and no generic words that say nothing, such as manager, util, helper, data or info.

## Why

Code is read far more often than it is written. A good name saves comments and prevents misreadings.

## Example

✅ Good

```
daysUntilDue = calculateDaysUntilDue(invoice)
```

❌ Bad

```
d = calc(i)
InvoiceHelper.process(data)
```
