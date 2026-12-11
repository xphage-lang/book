# Appendix

This appendix is the book's quick reference: the keywords, the
operators and symbols, the tools, and where to go next. Everything
here is covered in the chapters; this is the page to keep open while
you write.

## A — Keywords

`pulse` `atom` `shadow` `const` `flux` `global` `forge` `nexus` `impl` `enum` `probe` `diverge` `spawn` `beam` `return` `if` `elif` `else` `while` `for` `in` `break` `continue` `own` `ref` `mut_ref` `cast` `sizeof` `emit` `absorb` `bypass` `chronos` `proc` `env` `true` `false`

Grouped by job, the same list reads as a map of the language:

| Group | Keywords |
|---|---|
| Declarations | `pulse` `atom` `shadow` `const` `flux` `global` |
| Types and behaviour | `forge` `nexus` `impl` `enum` |
| Matching and flow | `probe` `diverge` `if` `elif` `else` `while` `for` `in` `break` `continue` `return` |
| Ownership | `own` `ref` `mut_ref` |
| Values and output | `spawn` `beam` `true` `false` |
| Conversion and size | `cast` `sizeof` |
| Events and system | `emit` `absorb` `bypass` `chronos` `proc` `env` |

## B — Operators and symbols

| Symbol | Meaning |
|---|---|
| `~link "mod"` | Link a module or package |
| `f"..."` | Interpolated string |
| `|>` | Pipeline |
| `->` | Return type / probe arm |
| `..` | Half-open range |
| `?` | Propagate `Option`/`Result` |
| `+=` `-=` `*=` `/=` | Compound assignment |

A few reminders from the chapters: `?` returns the error to the
caller (Chapter 10), `|>` passes a value through functions left to
right (Chapter 15), and `0..n` stops before `n`, which is why index
loops over collections use it (Chapter 9). Semicolons are fully
optional; one statement per line is the house style.

## C — Useful tools

| Tool | Purpose |
|---|---|
| `xphage` | Compiler (transpiler, LLVM, XIL and XIL native backends; `xphage --explain XPxxxx` explains diagnostics) |
| `xpm` | Package manager and project builder |
| `xforge` | Toolchain installer and updater |
| Spore | Decentralised package registry |

The division of labour: xforge installs and updates the toolchain
rustup-style (compiler plus XPM), XPM builds projects and manages
dependencies cargo-style, and Spore is the decentralised registry
where packages are pinned by commit and SHA-256 checksum on any git
host (Chapters 14 and 16). The seven official packages — `cli`,
`test`, `log`, `json`, `http`, `toml`, `rand` — are the fastest way
to see the ecosystem working together (Chapter 13).

## D — Where to go next

- Registry: <https://xphage-lang.github.io/Spore>
- Compiler: <https://github.com/xphage-lang/XPhage>
- Contact: aeoncorexbd@gmail.com

Install the toolchain with xforge, scaffold a project with
`xpm new`, and build something. Publish it back through Spore when
it is ready — the registry grows one pinned, checksummed,
maintainer-approved package at a time.

*From Silicon to the Stars.*
