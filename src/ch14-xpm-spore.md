# More About XPM and Spore

Chapter 8 introduced XPM for everyday project work and Chapter 13
watched it fetch the official packages. This chapter goes deeper:
the full command set, how Spore's decentralised registry works, and
what publishing your own package looks like.

## XPM commands

XPM is cargo-style: one tool scaffolds, builds, runs and publishes,
and its output announces each stage — `Fetching`, `Downloading`,
`Verifying`, `Compiling`, `Finished`, `Running`.

| Command | Purpose |
|---|---|
| `xpm new <name>` | Scaffold a project (`--lib` for a library) |
| `xpm add <package>` | Add a dependency from the registry or a git URL |
| `xpm build` / `xpm run` / `xpm check` | Build, run, type-check |
| `xpm remove <package>` | Remove a dependency |
| `xpm list` | List dependencies |
| `xpm lock` | Refresh the lockfile pins |
| `xpm publish` | Publish your package to the registry |

Dependencies are declared in `xpm.toml` and pinned in `xpm.lock`:
the lockfile records the exact commit and SHA-256 tree checksum of
every package, including transitive ones, so a build today and a
build next year install identical source.

`xpm add` accepts a registry name, a version requirement
(`name@1.0`, `name@=1.0.0`), or any git URL — GitHub, GitLab,
Codeberg, a self-hosted server, or an scp-style address. The
registry is a convenience and a trust layer, never a gatekeeper:
any git host works.

## Spore, the decentralised registry

Browse packages at <https://xphage-lang.github.io/Spore>. Spore
stores no package code: each entry pins a commit in the publisher's
repository with a SHA-256 tree checksum. Your code stays in your
repository, on whatever git host you choose; Spore holds only the
pin, the checksum and the metadata.

Publishing opens a pull request against the registry. Automated
validation checks the entry — format, pin and checksum — and a
maintainer reviews and merges it; there is no auto-merge. Package
pages show documentation fetched from the pinned commit, download
counts, versions, dependencies and the packages that depend on
yours, so what you read on the page is what the pin contains.

When XPM installs a package it fetches from the publisher's
repository at the pinned commit and verifies the checksum before
compiling. If the source does not match the pin, the build stops —
supply-chain integrity is checked on every install, not assumed.

## Official packages

Seven packages are published by the project itself, each in its own
repository with its own versioning, and merged into Spore at
official trust level:

| Package | Purpose |
|---|---|
| `cli` | Command-line argument parsing |
| `test` | Test harness with assertions |
| `log` | Structured logging |
| `json` | JSON path queries and building |
| `http` | HTTP client helpers |
| `toml` | TOML parsing and configuration |
| `rand` | Seeded random generation |

Chapter 13 used all seven in one program. They are also the model
for your own packages: a focused repository, a `xpm.toml` manifest,
tests run through the `test` harness, and a Spore entry pinning the
release commit. Publish with `xpm publish`, and your package is
installable by name — from your host, under your control.
