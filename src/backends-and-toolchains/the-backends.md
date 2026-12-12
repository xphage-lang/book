# The backends

| Backend | Path |
|---|---|
| Transpiler (default) | AST → C++17 → native binary |
| LLVM | AST → LLVM IR → native binary (`--backend=llvm`) |
| XIL | AST → XIL IR → C++ codegen → native binary (`--backend=xil`) |
| XIL native | AST → XIL IR → x86_64/AArch64 ELF → native binary (`--backend=xil-native`) |

- The **transpiler** is the default. It lowers your program to
  C++17 and lets your system C++ compiler produce the native
  binary, which makes it the most portable path.
- The **LLVM** backend lowers to LLVM IR and compiles natively
  through LLVM, for the optimisation pipeline that ecosystem
  provides.
- **XIL** is XPhage's own intermediate representation, generating
  C++ from that IR.
- **XIL native** is XIL's own native codegen: the IR
  lowers directly to an ELF object — no LLVM, no generated
  C++ — and links against the runtime. LLVM is optional, not
  mandatory. It targets x86_64 and AArch64 Linux at parity with
  each other, and covers the full language surface the other
  backends cover: scalars, strings, control flow, calls,
  closures, collections, forge/enum values with `probe`,
  `ref`/`mut_ref` parameters, `flux` state and the standard
  library. A construct outside its coverage is named with a
  clear error, so you always know which backend a program
  needs.

```sh
xphage main.xp
xphage --backend=llvm main.xp
xphage --backend=xil main.xp
xphage --backend=xil-native main.xp   # x86_64 / AArch64 Linux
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
