# AGENTS.md — Working Guide for AI Agents on `homebrew-tap`

`nomancry-inprod/homebrew-tap` is the official Homebrew tap for **[NC (Nomancry)](https://github.com/nomancry-inprod/nomancry)** on macOS (`arm64` / `x86_64`) and Linux (`arm64` / `x86_64`).

## Core Invariants

1. **SHA-256 verification**: Every release tarball URL in `Formula/` must match the exact SHA-256 published in `nomancry-inprod/nomancry` release `SHA256SUMS`.
2. **Valid Ruby formula syntax**: Validate all formulas locally with `ruby -c Formula/*.rb` (and `brew audit --strict` when Homebrew is available).
3. **Brand & Extension Policy**: Use strictly **`nc`**, **`nomancry-inprod`**, and **`.nc`** in all new docs, formulas, and workflows. Do not introduce legacy brand names or deprecated extensions.

## Repository Map

| Path | Responsibility |
| :--- | :--- |
| `Formula/` | Homebrew formula definitions |
| `.github/workflows/test.yml` | Linux/macOS formula verification workflow |
| `assets/brand/` | Monochrome Nomancry banner and logo assets |
| `README.md` | Install and upgrade instructions |

## Local Verification

```sh
ruby -c Formula/*.rb
```

## Versioning & Release Policy

- Follow **`MAJOR.FEATURE.HOTFIX`** (`X.Y.Z`): Major = breaking/architecture changes, Feature = backward-compatible features, Hotfix = bug/security fixes.
- **Never** bump formula versions or cut release tags autonomously unless explicitly instructed by the maintainer.

## Git & Pull Request Workflow

- Never push directly to `main`. Create a descriptive branch (`docs/...`, `feat/...`, `fix/...`), commit docs-only changes with `[skip ci]`, self-review `git diff`, open a PR against `main`, and merge via `gh pr merge --squash --delete-branch`.
