---
id: ERRORS-04
title: Validate at the boundaries and fail fast
level: recommended
verification: [review]
status: active
---

## Rule

Data entering the system (requests, files, messages, responses from other services) is validated as soon as it enters, and rejected right there if it is invalid. The domain works with data that is already valid.

## Why

Validating at the boundary avoids repeating checks throughout the code and stops invalid data from traveling until it breaks something far from where it came in.

## Example

✅ Good

```
boundary:  email = Email.create(request.email)   // fails here if invalid
domain:    registerUser(email)                   // receives a valid Email
```

❌ Bad

```
domain:    registerUser(text)
             if text does not contain "@" ...    // validation repeated inside the domain
```
