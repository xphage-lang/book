# Official packages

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

*An I/O Project* used all seven in one program. They are also the model
for your own packages: a focused repository, a `xpm.toml` manifest,
tests run through the `test` harness, and a Spore entry pinning the
release commit. Publish with `xpm publish`, and your package is
installable by name — from your host, under your control.
