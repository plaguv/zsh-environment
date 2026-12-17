---
name: suggest-commit-message
description: Draft a Conventional Commit message from current Git changes and suggest a split when they serve unrelated purposes.
---

## Inspect the changes

Run `git status --short --untracked-files=all` and `git diff --cached`.
Respect any selection the user specifies. Otherwise, use only staged changes
if present, even for partially staged files. If nothing is staged, inspect
`git diff` and read the non-ignored untracked files. If there are no changes
in scope, say so and stop. Do not stage or commit unless explicitly asked.

## Write the message

Follow [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/).
Write in English. Preserve original component names and identifiers when
translating them would obscure what changed.

- Title: `type(scope): description`. Choose the first type matching the
  primary purpose: `feat` (new capability), `fix` (bug correction), `perf`
  (performance), `refactor` (internal restructuring), `docs`, `test`,
  `build`, `ci`, `style` (formatting), or `chore` (other maintenance).
- Use a lowercase scope only when one named component covers the change.
  For breaking changes, put `!` immediately before `:` and describe the
  incompatibility in the title.
- Start the description with a lowercase imperative verb. Name the concrete
  outcome, omit the final period, and keep the title within 72 characters.
- Default to the title alone. Add a body only if omitting it would leave a
  non-obvious workflow change, required action, or important consequence
  unclear. After one blank line, explain just that point in one or two short
  sentences. Do not recap the diff or add footers or trailers.

Return one copyable code block. If a single title would hide unrelated goals,
briefly explain why and suggest a split with one message per group instead.
Keep supporting tests and documentation with the change they describe.
