# Projects with XPM

For anything beyond one file, let XPM manage the project. XPM is XPhage's package manager, in the cargo tradition:

```sh
xpm new myapp
cd myapp
xpm add json
xpm build
xpm run
```

`xpm new` scaffolds a project, `xpm add` records a dependency, and `xpm build` / `xpm run` compile and run with cargo-style progress output. Dependencies are declared in the project's `xpm.toml` manifest and pinned in `xpm.lock` — exact commit plus SHA-256 checksum. What you reviewed is exactly what installs, and a teammate building the same project gets the same code you did.

The toolchain itself is managed by xforge, which installs and updates the compiler and XPM together, rustup-style; *Getting Started* covered installation and *Backends and Toolchains* covers toolchains and backends.
