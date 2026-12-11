# More About XPM and Spore

## XPM commands

| Command | Purpose |
|---|---|
| `xpm new <name>` | Scaffold a project (`--lib` for a library) |
| `xpm add <package>` | Add a dependency from the registry or a git URL |
| `xpm build` / `xpm run` / `xpm check` | Build, run, type-check |
| `xpm remove <package>` | Remove a dependency |
| `xpm list` | List dependencies |
| `xpm lock` | Refresh the lockfile pins |
| `xpm publish` | Publish your package to the registry |

`xpm add` accepts a registry name, a version requirement (`name@1.0`, `name@=1.0.0`), or any git URL — GitHub, GitLab, Codeberg, or your own server.

## Spore, the decentralised registry

Browse packages at <https://xphage-lang.github.io/Spore>. Spore stores no package code: each entry pins a commit in the publisher's repository with a SHA-256 tree checksum. Publishing opens a pull request; automated validation checks the entry, and a maintainer merges it. Package pages show documentation fetched from the pinned commit, download counts, versions and dependencies.

## Official packages

| Package | Purpose |
|---|---|
| `cli` | Command-line argument parsing |
| `test` | Test harness with assertions |
| `log` | Structured logging |
| `json` | JSON path queries and building |
| `http` | HTTP client helpers |
| `toml` | TOML parsing and configuration |
| `rand` | Seeded random generation |
