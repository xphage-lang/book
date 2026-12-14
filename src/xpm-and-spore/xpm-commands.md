# XPM commands

XPM is cargo-style: one tool scaffolds, builds, runs and publishes,
and its output announces each stage — `Fetching`, `Downloading`,
`Verifying`, `Compiling`, `Finished`, `Running`.

| Command | Purpose |
|---|---|
| `xpm new <name>` | Scaffold a project (`--lib` for a library; `--template=tri-modular\|fusion\|game\|web\|lib` for a dedicated starter per shape) |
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

## Building a full `.xui` app

A `.xui` `[build] entry` plus a `fusion-ui` dependency builds
and runs end to end with `xpm run`: dependency and project
sources are collected recursively (`.xh`/`.xp`/`.xp0`/`.xui`
under `src/`), so nested engine module trees contribute
correctly, and a dependency's own app entry is never injected.
`xpm new --template=fusion` scaffolds exactly that app — a
`.xui` entry, the fusion-ui git dependency and a professional
XPhage-style screen — ready to run. Every template
(tri-modular, fusion, game, web, lib) builds and runs with
`xpm run` as scaffolded.
