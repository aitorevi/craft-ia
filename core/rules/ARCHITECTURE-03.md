---
id: ARCHITECTURE-03
title: The existing architecture is respected
level: recommended
verification: [review]
status: active
---

## Rule

A change follows the structure, patterns and conventions the repository already has. Changing the architecture is an explicit team decision that gets recorded, for example in a decision log, never a side effect of a task.

## Why

Mixing styles in one repository makes it harder to follow than any of those styles on its own. AI assistants tend to apply the pattern they know instead of the one the repository uses.

## Example

✅ Good

```
// the repository organizes code by use case
use-cases/ConfirmOrder
use-cases/CancelOrder            ← new, same pattern
```

❌ Bad

```
use-cases/ConfirmOrder
services/OrderService.cancel     ← new pattern for a single task
```
