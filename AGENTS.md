# AGENTS.md

Shared instructions for every project under `~/projects/`. Project-specific files may add to these rules but should not contradict them.

## Branching

- Never work directly on `main`. Do not commit to it or push to it.
- Before making any change, either switch to an existing working branch or create a new one.
- New branches use a short, descriptive name with a type prefix that matches the change, for example `feat/add-export`, `fix/login-redirect`, `chore/update-deps`.
- If the current branch is `main`, stop and create or switch to a working branch first.

## Commits: Conventional Commits

All commit messages follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

- Allowed types: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`.
- Use `feat` for a new feature (minor version bump) and `fix` for a bug fix (patch bump).
- Breaking changes use `!` after the type/scope (for example `feat(api)!: drop v1 endpoints`) or a `BREAKING CHANGE:` footer (major bump).
- Keep the description short, imperative, and lowercase, with no trailing period.

## Versioning: Semantic Versioning

All versioned projects follow [Semantic Versioning](https://semver.org/) `MAJOR.MINOR.PATCH`:

- `MAJOR` for incompatible or breaking changes.
- `MINOR` for backward-compatible new features.
- `PATCH` for backward-compatible bug fixes.
- Tag releases as `vMAJOR.MINOR.PATCH` (for example `v1.4.0`).
- Pre-releases use a suffix such as `v2.0.0-beta.1`.
- Derive the next version from the commit types since the last tag: `BREAKING CHANGE` or `!` means major, `feat` means minor, `fix` means patch.
- Do not bump the version unless the task is a release or the user asks for one.
