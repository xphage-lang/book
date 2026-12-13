# Tooling: Formatter, Documentation and Language Server

Three tools ship inside the compiler binary as subcommands —
`xphage fmt`, `xphage doc` and `xphage lsp` — because each one
needs the compiler itself: the formatter reads the lexer's exact
view of strings and comments, the language server publishes
diagnostics from the real semantic analyzer, and the
documentation generator verifies examples by compiling them.
One binary, one version number, nothing extra to install.

In this chapter:

- [Formatting with `xphage fmt`](tooling/formatting.md)
- [Documentation with `xphage doc`](tooling/documentation.md)
- [The language server](tooling/language-server.md)
- [Editor support: the VS Code extension](tooling/vs-code-extension.md)
