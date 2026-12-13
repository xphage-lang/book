# C — Useful tools

| Tool | Purpose |
|---|---|
| `xphage` | Compiler (transpiler, LLVM, XIL and XIL native backends; `xphage --explain XPxxxx` explains diagnostics) |
| `xphage fmt` | Formatter — idempotent, standard-library style, `--check` for CI |
| `xphage doc` | API documentation from `///` comments, with verified examples |
| `xphage lsp` | Language server for editors (diagnostics, completion, hover, definition) |
| VS Code extension | Highlighting, LSP features, formatting and snippets in Visual Studio Code |
| `xpm` | Package manager and project builder |
| `xforge` | Toolchain installer and updater |
| Spore | Decentralised package registry |

The division of labour: xforge installs and updates the toolchain
rustup-style (compiler plus XPM), XPM builds projects and manages
dependencies cargo-style, and Spore is the decentralised registry
where packages are pinned by commit and SHA-256 checksum on any git
host (Chapters 14 and 16). The seven official packages — `cli`,
`test`, `log`, `json`, `http`, `toml`, `rand` — are the fastest way
to see the ecosystem working together (*An I/O Project*).
