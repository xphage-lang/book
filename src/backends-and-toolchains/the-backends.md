# The backends

| Backend | Path |
|---|---|
| Transpiler (default) | AST → C++17 → native binary |
| LLVM | AST → LLVM IR → native binary (`--backend=llvm`) |
| XIL | AST → XIL IR → C++ codegen → native binary (`--backend=xil`) |
| Lysogen | AST → XIL IR → XCU object → native binary (`--backend=lysogen`) |

- The **transpiler** is the default. It lowers your program to
  C++17 and lets your system C++ compiler produce the native
  binary, which makes it the most portable path.
- The **LLVM** backend lowers to LLVM IR and compiles natively
  through LLVM, for the optimisation pipeline that ecosystem
  provides.
- **XIL** is XPhage's own intermediate representation, generating
  C++ from that IR.
- **Lysogen** is XPhage's own native backend (formerly called
  xil-native; that spelling still works as an alias): the IR
  lowers directly to **XCU**, XPhage's own relocatable object
  format (`--emit=xcu`) — no LLVM, no generated C++. On Linux
  x86_64 the **Lysogen linker** (`xphage link`) links XCU
  objects with ELF objects/archives into an executable itself,
  PLT/GOT, copy relocations and TLS included, with no cc/ld;
  `--emit=obj` still writes an ELF object for interop. Since
  v0.2.2 the own linker also links **AArch64 executables for
  Linux glibc/musl, Android, FreeBSD, NetBSD and OpenBSD** — no
  cross toolchain (x86_64 own-linking covers Linux glibc/musl).
  The architecture is taken from the input objects
  (mixed-architecture inputs are a hard error), each platform
  gets its real loader, `DT_NEEDED` sonames and synthesized
  `_start`, and `xphage link` takes `--platform=`,
  `--needed=SONAME` and `--interp=PATH`. So
  `xphage build --backend=lysogen --target=aarch64-unknown-freebsd`
  cross-links from an x86_64 host given a target-platform
  `libxprt.a` (`XPHAGE_CROSS_XPRT`) and the target sysroot lib
  dir via `-L`. macOS, Windows, DragonFly and x86_64
  BSD/Android builds still use the system linker driver. Proof
  levels, stated plainly: Linux execution is harness/CI-verified;
  the AArch64 musl/Android/BSD legs are structural checks until
  run on target systems. LLVM is
  optional, not mandatory. It targets x86_64 and AArch64 at parity with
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
xphage --backend=lysogen main.xp   # x86_64 / AArch64, XCU + own linker (Linux, Android, FreeBSD/NetBSD/OpenBSD AArch64)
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

## WebAssembly

The LLVM backend can cross-build to WebAssembly:
`xphage build --backend=llvm --target=wasm32-wasi app.xp`
produces a WASI module (it needs wasi-sdk via
`XPHAGE_WASI_SDK` and the wasm32 runtime archive from the
`wasm32-wasi` release asset, which ships runtime + standard
library source only — no compiler binary; a host compiler
does the cross-build). Programs run under any WASI host
(Node, wasmtime, a browser with a WASI shim) with stdout,
exit codes and preopened-directory file IO, and declarative
`.xui` + `flux` apps build the same way. Sandbox limits are
explicit errors, never silent stubs: networking reports
IoError kind 8, and subprocesses / dlopen-backed TLS, crypt
and gfx fail loudly.
