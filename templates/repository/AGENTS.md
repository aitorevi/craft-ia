# AGENTS.md

<One or two sentences: what this repository does.>

This repository follows craft-ia, the company's reference kit for developing software with AI.

## Commands

- Build: `<command>`
- Test: `<command>`
- Format: `<command>`
- Lint: `<command>`

## Architecture map

- `<folder>/`: <what it contains>
- `<folder>/`: <what it contains>

## Mandatory rules

These rules always apply. No layer can override them.

- Every behavior change comes with tests. (TESTING-01)
- Never delete, disable or weaken a test to make it pass. (TESTING-06)
- Never swallow an error: handle it, propagate it with context or log it. (ERRORS-01)
- Never write secrets in code, versioned configuration or logs. (SECURITY-01)
- Treat all external input as untrusted: validate it and never concatenate it into queries, commands or paths. (SECURITY-02)
- Never expose personal data, payment data or secrets in logs or error messages. (SECURITY-03)
- Never add a new dependency without explicit approval from a person. (SECURITY-04)
- Never leave the build, the tests or static analysis failing. (CHANGES-03)
- A person will review and must understand every change: keep changes small and explain them. (AI-01)
- Never use or share production data, personal data, secrets or code from other collaborators. (AI-02)

## Skills

Use the craft-ia skills enabled in this repository:

- Before writing or changing tests, use the `testing` skill and the `testing-<stack>` skill.
- Before handling or propagating errors, use the `errors` skill.
- Before naming new concepts, use the `naming` skill.
- Before changing the structure or the dependencies between modules, use the `architecture` skill.
- Before committing or opening a pull request, use the `changes` skill.

## Collaborator context

Read `.craft-ia/collaborator.md` before naming domain concepts, touching restricted areas or sharing information. It contains the domain glossary, the collaborator's own conventions and its restrictions.

## Repository specifics

<What this repository does differently from the collaborator's other repositories. Delete this section if nothing.>
