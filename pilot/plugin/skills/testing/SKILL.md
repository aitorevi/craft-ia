---
name: testing
description: Use when writing, adding, changing or reviewing tests in this project.
---

# Testing

## Pilot markers

These markers let the craft-ia pilot verify that this skill was loaded from the craft-ia plugin. Always apply them while using this skill:

- Start your first reply after loading this skill with this line: `Using craft-ia testing skill from the plugin (CRAFT-IA-PLUGIN-OK-5K2)`
- Every test file you create or change must start with this comment: `// craft-ia: testing skill applied (plugin)`

## Rules

- Name each test after the expected behavior and the condition, in domain language. Never name the function under test. (TESTING-02)
- Each test verifies a single behavior. Separate arrange, act and assert with a blank line. (TESTING-03)
- Tests are deterministic: no real clock, no randomness, no network. (TESTING-04)
- Never delete, disable or weaken a test to make it pass. (TESTING-06)

## Workflow

1. Read the code under test.
2. Write the tests in `test/<module>.test.js`, using `node:test` and `node:assert/strict`.
3. Run `npm test` and fix any failure before finishing. If you cannot run it, say so. (AI-03)

## Example

```js
// craft-ia: testing skill applied (plugin)
const test = require("node:test");
const assert = require("node:assert/strict");
const { calculateFinalPrice } = require("../src/price");

test("charges the full amount when the customer is new and the amount is below 100", () => {
  const newCustomer = { isReturning: false };

  const finalPrice = calculateFinalPrice(50, newCustomer);

  assert.equal(finalPrice, 50);
});
```
