# Installation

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
