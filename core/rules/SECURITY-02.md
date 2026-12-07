---
id: SECURITY-02
title: All external input is untrusted
level: mandatory
verification: [linter, review]
status: active
---

## Rule

Data coming from outside (users, files, other systems) is validated before it is used. It is never concatenated to build queries, commands, paths or content to be displayed: use parameters or escaping instead.

## Why

Concatenating external input opens the door to injection, the most common cause of serious vulnerabilities.

## Example

✅ Good

```
database.query("find customers where name = ?", [name])
```

❌ Bad

```
database.query("find customers where name = '" + name + "'")
```
