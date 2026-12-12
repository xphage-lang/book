# Getting Started

## Installation

Install the whole toolchain — xforge, the XPhage compiler and XPM — with one command:

```sh
# Linux / macOS
curl -sSf https://raw.githubusercontent.com/xphage-lang/xforge/main/scripts/install.sh | sh
```

```powershell
# Windows (PowerShell)
irm https://raw.githubusercontent.com/xphage-lang/xforge/main/scripts/install.ps1 | iex
```

Then put the toolchain on your `PATH`:

```sh
eval "$(xforge env)"
xphage --version
xpm version
xforge version
```

Compiling programs uses your system C++ compiler for the final link (`g++` or `clang++`; MinGW-w64 on Windows). XPM also uses `git`.

Updating later is one command:

```sh
xforge update
```

## Hello, XPhage!

Create `main.xp`:

```xphage
{{#include ../examples/01-hello.xp}}
```

Run it:

```sh
xphage main.xp
```

```text
Hello, XPhage!
Welcome, Nahid — it is 2026.
2 + 3 = 5
```

`beam` prints a line. An f-string, `f"..."`, interpolates any expression inside `{ }`.

For a quick script, `pulse main` is optional: top-level statements
run directly, in order, as the program's entry point. Declarations
such as `pulse` definitions sit alongside them, ready to call:

```xphage
{{#include ../examples/36-hello-top-level.xp}}
```

```text
Hello, world!
Hello, XPhage!
```

Reach for an explicit `pulse main` as a program grows — it names
the entry point, can return an exit code with `pulse main() -> int`,
and is the form projects and libraries use.

To build a native binary instead of running immediately:

```sh
xphage build main.xp
```

## Hello, XPM!

For anything beyond one file, let XPM manage the project:

```sh
xpm new hello
cd hello
xpm run
```

XPM prints cargo-style progress — `Compiling`, `Finished in …s`, `Running` — and your program's output follows.
