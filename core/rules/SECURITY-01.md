---
id: SECURITY-01
title: No secrets in code or logs
level: mandatory
verification: [linter, review]
status: active
---

## Rule

Passwords, keys, tokens and certificates are never written in code, in versioned configuration files or in logs. They are read from a secrets store or from the environment configuration.

## Why

A secret that reaches version history is considered leaked, even if it is deleted afterwards. With AI there is an extra risk: whatever is in the code ends up in the context sent to the tool.

## Example

✅ Good

```
apiKey = configuration.secret("PAYMENT_GATEWAY_KEY")
```

❌ Bad

```
apiKey = "sk_live_51H8xK..."
log("Connecting with key " + apiKey)
```
