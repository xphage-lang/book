# Packages, Modules and the Tri-Modular Architecture

As a program grows, two kinds of organisation matter: how your code is divided up, and how it reuses code other people wrote. This chapter covers both — modules linked with `~link`, projects managed by XPM, packages published through Spore, and XPhage's tri-modular architecture for larger codebases. Chapter 14 returns to XPM and Spore in depth.

## Modules with `~link`

Standard library modules are linked by name, one line per module, at the top of the file:

```xphage
~link "string"
~link "json"
~link "net"
```

You have already used this: Chapter 2 linked `"json"` to get `json_parse` and friends, and Chapter 7 linked `"core"` for `Option` and `Result`. Linking is explicit on purpose — a reader can see, from the first lines of a file, which parts of the standard library the program depends on. Chapter 15 tours what those modules provide.

## Two architectures, by design

XPhage has two intentional architectures, and neither is an afterthought:

- **`.xp` single file** — the beginner on-ramp. Everything in one file; start here, as every example so far has done.
- **Tri-modular** — three layers for growing projects: `.xh` for Logic, `.xui` for UI, and `.xp0` for Engine (execution).

```sh
xphage main.xp                  # single file
xphage models.xh main.xp0       # logic + execution layers
xphage split main.xp            # split a .xp into .xh + .xui + .xp0
```

The idea mirrors how real systems separate concerns. Logic — types and definitions — lives in `.xh`. The interface lives in `.xui`. Execution — the code that runs and drives the program — lives in `.xp0`. A `.xp` file is internally separated into those same Logic, UI and Execution layers and reassembled in that order, which is why the two architectures are one language, not two: the single file is the layers folded together, and `xphage split` unfolds them when the project asks for structure.

The compiler validates the layers. An execution statement in a `.xh` Logic file, or a UI declaration outside `.xui`, draws a diagnostic pointing you to the right layer — the compiler teaches the architecture as you use it, rather than leaving it as a convention in a README. And the layers compose pragmatically: a self-sufficient `.xp` compiles standalone, while a project can pass its layer files together, as in `xphage models.xh main.xp0` above.

Start in one file. Split when the project asks for structure — not before. The on-ramp and the architecture are the same road at different mile markers.

## Projects with XPM

For anything beyond one file, let XPM manage the project. XPM is XPhage's package manager, in the cargo tradition:

```sh
xpm new myapp
cd myapp
xpm add json
xpm build
xpm run
```

`xpm new` scaffolds a project, `xpm add` records a dependency, and `xpm build` / `xpm run` compile and run with cargo-style progress output. Dependencies are declared in the project's `xpm.toml` manifest and pinned in `xpm.lock` — exact commit plus SHA-256 checksum. What you reviewed is exactly what installs, and a teammate building the same project gets the same code you did.

The toolchain itself is managed by xforge, which installs and updates the compiler and XPM together, rustup-style; Chapter 1 covered installation and Chapter 16 covers toolchains and backends.

## Spore, the decentralised registry

Packages are published through Spore, a decentralised registry with a deliberate design: Spore stores no package code. Each registry entry pins a commit in the publisher's own git repository — on any git host, not only GitHub — together with a SHA-256 tree checksum. Publishing opens a pull request against the registry; automated validation checks the entry, and a maintainer approves and merges it. There is no auto-merge.

For you as a user, the experience is simple: `xpm add <package>` resolves the entry, fetches the pinned commit, verifies the checksum, and records the pin in your lockfile. For you as a publisher, your code stays in your repository under your control; the registry holds only the pin. The official packages — `cli`, `test`, `log`, `json`, `http`, `toml` and `rand` — are published exactly this way, each in its own repository.

## Choosing how to organise

A short guide, in order of growth:

1. **One `.xp` file** while you are exploring or the program is small.
2. **An XPM project** once you want dependencies, a manifest and a lockfile — which is to say, once the program matters.
3. **Tri-modular layers** when Logic, UI and Engine concerns start crowding each other in one file; `xphage split` gets you there from where you are.

Each step keeps the previous one's code. Nothing is thrown away as the project grows; it is only given more structure.

## Summary

`~link` brings in standard library modules explicitly. The `.xp` single file and the tri-modular `.xh`/`.xui`/`.xp0` layers are two views of one architecture, with `xphage split` converting between them and the compiler validating the layers. XPM manages projects and dependencies with a manifest and a pinned, checksummed lockfile, and Spore publishes packages decentralised — code in the publisher's repository, pins in the registry. Next, the collections every program reaches for.
