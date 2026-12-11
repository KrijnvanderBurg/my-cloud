# Git Commit Message Convention

All commits MUST follow:

`type(scope): description`

- Scope is mandatory, concise, lowercase and meaningful.
- Scopes are open-ended, but strongly prefer existing project scopes and terminology. Introduce new scopes only when necessary.
- Use one scope per commit.
- Use imperative mood.
- Use lowercase except for proper names.
- No ending punctuation.
- Maximum subject length: 100 characters; prefer concise descriptions.
- One logical change per commit. Never combine unrelated changes.

**Allowed types:**

`feat`, `fix`, `refactor`, `perf`, `test`, `docs`, `style`, `build`, `ci`, `chore`, `revert`.

**Commit rules:**

- Base messages on actual changes, not task descriptions.
- Inspect the diff before composing the message.
- Dependency updates use `chore(deps)`.
- No commit body, issue references, closing keywords or footers.
- Breaking changes are the sole exception: mark with `!` after the scope and include a `BREAKING CHANGE:` body explaining the incompatibility.
- Do not create commits unless explicitly requested or authorized by the workflow.

**Examples:**

- `feat(auth): add Google authentication`
- `fix(api): handle expired tokens`
- `chore(deps): upgrade dependencies`
- `chore(tooling): configure ESLint`
- `feat(api)!: change authentication response`
