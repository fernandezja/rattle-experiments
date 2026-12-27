# Repository guidance

## Project

This repository contains small Rattle language experiments and learning exercises. Keep examples focused, runnable, and documented in English.

## Changes

- Preserve the existing folder-per-experiment organization.
- Prefer small examples with a clear purpose and expected output.
- Keep scripts portable across Windows, Linux, and macOS when practical.
- Do not commit generated binaries, compiler output, local editor state, or secrets.
- Use the Docker image documented in `README.md` when running examples locally.

## Commit messages

Use Conventional Commits:

```text
<type>(<optional scope>): <short imperative summary>
```

Common types include `feat`, `fix`, `docs`, `test`, `refactor`, `build`, and `chore`.

Examples:

```text
feat(greeting): add a Force greeting example
fix(runner): handle missing source files
 docs(readme): explain Windows and Linux usage
```

Do not include the leading space shown before `docs` in the last example. Valid form:

```text
docs(readme): explain Windows and Linux usage
```
