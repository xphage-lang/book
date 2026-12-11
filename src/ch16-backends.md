# Backends and Toolchains

One `xphage` binary carries every backend; the same program behaves the same on each:

| Backend | Path |
|---|---|
| Transpiler (default) | AST → C++17 → native binary |
| LLVM | AST → LLVM IR → native binary (`--backend=llvm`) |
| XIL | AST → XPIR → native binary (`--backend=xil`) |

```sh
xphage main.xp
xphage --backend=llvm main.xp
xphage --backend=xil main.xp
xphage -O main.xp          # optimised build
xphage --emit=cpp main.xp  # inspect the generated C++
xphage repl                # interactive REPL
```

**xforge** manages toolchains rustup-style:

```sh
xforge install        # latest compiler + XPM
xforge update         # refresh both
xforge list           # installed toolchains
xforge use <version>  # switch
xforge doctor         # check your setup
```

Pin a toolchain per project with a `.xphage-version` file and every contributor builds with the same compiler.
