<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/brand/orbit-dark.png">
    <source media="(prefers-color-scheme: light)" srcset="assets/brand/orbit-light.png">
    <img src="assets/brand/orbit-light.png" width="280" alt="homebrew-tap logo">
  </picture>
</p>

# nomancry-inprod/homebrew-tap

Official Homebrew tap for **[NC (Nomancry)](https://github.com/nomancry-inprod/nomancry)** on macOS (`arm64` / `x86_64`) and Linux (`arm64` / `x86_64`).

## Install

```sh
brew install nomancry-inprod/tap/nc
nc --version
```

`nc run` and `nc build` also require a C99 compiler, such as Clang or GCC.

## Upgrade

```sh
brew update && brew upgrade nc
```

## Contributing

See [`AGENTS.md`](AGENTS.md) for formula verification, `MAJOR.FEATURE.HOTFIX` versioning, and Pull Request guidelines.
