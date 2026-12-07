---
id: SECURITY-04
title: No new dependencies without approval
level: mandatory
verification: [review]
status: active
---

## Rule

Adding a new library or package requires explicit approval from a team member. That person checks that it exists, that it is maintained, that its license is compatible and that nothing already in the project does the same job.

## Why

Every dependency is third-party code running with our permissions. AI assistants can suggest packages that do not exist or whose names are almost identical to real ones, and attackers exploit that gap.

## Example

✅ Good

```
pull request: "Add a library to read spreadsheets"
  reason, alternatives considered, license
  approved by: <team member>
```

❌ Bad

```
the AI adds three new packages to format a date
```
