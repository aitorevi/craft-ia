# AGENTS.md

Instructions for AI assistants working in this repository.

## What this repository is

craft-ia is the company's reference kit for developing software with AI. Read `README.md` to understand the layers and the structure before making any changes.

## Rules for editing this repository

- Everything an AI reads (rules, skills, templates, conventions, examples, `pilot/sandbox/` and this file) is written in English. Documentation for people (`README.md` files, `docs/` and `pilot/results.md`) is written in Spanish.
- All file and folder names are in English.
- `core/` is stack-agnostic: do not mention languages, frameworks, libraries or tools. Examples use pseudocode.
- Anything specific to a language goes in `stacks/<stack>/`.
- Never add information about a specific collaborator: client names, domain, code or data.
- Every new rule follows `core/rules/_template.md`. An ID is never reused, even after its rule is retired.
- Rule categories are full English words, never abbreviations (`TESTING-01`, not `TEST-01`).
- Skills and stack packs refer to rules by ID instead of repeating them.
- Keep what is always loaded short; details go in skills or linked documents.
- If you change the structure, update the tree in `README.md`.
- Record every significant decision in `docs/decisions/` using its template, and add it to the index. Never edit an accepted decision: write a new one that supersedes it.
- `pilot/` (sandbox, plugin and phase 2 settings) is a throwaway test setup for checking AI tools. It is not part of the kit, and its pilot markers must stay unique to it.
- Keep `pilot/plugin/` and its entry in both `marketplace.json` files while https://github.com/microsoft/copilot-intellij-feedback/issues/2257 is open: that bug report uses them to reproduce the problem.
- `.claude-plugin/` and `.github/plugin/` at the root make this repository a plugin marketplace. Both `marketplace.json` files must list the same plugins.
