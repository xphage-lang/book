# Packages, Modules and the Tri-Modular Architecture

## Modules with `~link`

Standard library modules are linked by name:

```xphage
~link "string"
~link "json"
~link "net"
```

## Two architectures, by design

XPhage has two intentional architectures:

- **`.xp` single file** — the beginner on-ramp. Everything in one file.
- **Tri-modular** — `.xh` Logic, `.xui` UI and `.xp0` Engine layers for growing projects.

```sh
xphage main.xp                  # single file
xphage models.xh main.xp0       # logic + execution layers
xphage split main.xp            # split a .xp into .xh + .xui + .xp0
```

Start in one file; split when the project asks for structure. The compiler validates the layers — an execution statement in a `.xh` Logic file, or a UI declaration outside `.xui`, draws a diagnostic pointing you to the right layer. A `.xp` file is internally separated into Logic, UI and Execution layers and reassembled in that order, which is why the two architectures are one language, not two.

## Projects with XPM

```sh
xpm new myapp
cd myapp
xpm add json
xpm build
xpm run
```

Dependencies are recorded in `xpm.toml` and pinned — exact commit plus SHA-256 checksum — in `xpm.lock`. What you reviewed is exactly what installs.
