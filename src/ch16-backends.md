# Backends and Toolchains

One `xphage` binary carries every backend; you choose per build, and
the same program behaves the same on each. That agreement is a
design rule, not an accident: a program's meaning belongs to the
language, not to whichever backend happened to compile it.

## The backends

| Backend | Path |
|---|---|
| Transpiler (default) | AST → C++17 → native binary |
| LLVM | AST → LLVM IR → native binary (`--backend=llvm`) |
| XIL | AST → XIL IR → C++ codegen → native binary (`--backend=xil`) |
| XIL native | AST → XIL IR → x86_64 ELF → native binary (`--backend=xil-native`) |

- The **transpiler** is the default. It lowers your program to
  C++17 and lets your system C++ compiler produce the native
  binary, which makes it the most portable path.
- The **LLVM** backend lowers to LLVM IR and compiles natively
  through LLVM, for the optimisation pipeline that ecosystem
  provides.
- **XIL** is XPhage's own intermediate representation, generating
  C++ from that IR.
- **XIL native** is XIL's own native codegen: the IR
  lowers directly to an x86_64 ELF object — no LLVM, no generated
  C++ — and links against the runtime. LLVM is optional, not
  mandatory. It runs on x86_64 Linux and covers scalars,
  strings, control flow, calls, closures over scalar captures,
  `probe` patterns and more. Programs that use the full language
  surface — collections, forge/enum values, the whole standard
  library — compile with `--backend=xil` or `--backend=llvm`;
  XIL native names any construct outside its coverage with a
  clear error, so you always know which backend a program
  needs.

```sh
xphage main.xp
xphage --backend=llvm main.xp
xphage --backend=xil main.xp
xphage --backend=xil-native main.xp   # x86_64 Linux
xphage -O main.xp          # optimised build
xphage --emit=cpp main.xp  # inspect the generated C++
xphage repl                # interactive REPL
```

`--emit=cpp` is worth trying once: seeing the generated C++ for a
small program demystifies what the transpiler does with your
pulses, forges and collections. The REPL, meanwhile, is the fastest
way to try a language idea before committing it to a file.

Whichever backend you pick, distribution stays simple: one
self-contained archive per platform carries the compiler, the
standard library source and the runtime, so the binary you install
is the whole system.

## Toolchains with xforge

**xforge** manages toolchains rustup-style — install, update,
switch and diagnose, without hand-managing paths:

```sh
xforge install        # latest compiler + XPM
xforge update         # refresh both
xforge list           # installed toolchains
xforge use <version>  # switch
xforge doctor         # check your setup
```

`xforge install` installs the compiler plus XPM as a component, and
`xforge update` refreshes both, so the toolchain moves as one unit.
`xforge doctor` checks your setup when something feels off, and
`eval "$(xforge env)"` puts the active toolchain on your `PATH`
(Chapter 1).

Pin a toolchain per project with a `.xphage-version` file and every
contributor builds with the same compiler — the per-project pin
wins over your personal default, exactly as a lockfile pins
dependencies (Chapter 14). Between xforge for the compiler, XPM for
packages and Spore for the registry, every moving part of a build
is pinned, verifiable and reproducible.
