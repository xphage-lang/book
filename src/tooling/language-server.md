# The language server

`xphage lsp` speaks the Language Server Protocol over standard
input/output, so any LSP-capable editor — VS Code, Neovim, Zed
and others — gets XPhage support from the compiler itself:

- **Live diagnostics** from the real semantic analyzer, with the
  same `XP` codes, spans and messages the compiler prints,
  including standard-library `~link` resolution.
- **Completion** for keywords, standard-library modules after
  `~link`, and the document's own declarations with signatures.
- **Hover** showing a declaration's signature, and
  **go-to-definition** jumping to the declaration in the current
  file.

Documents sync in full, and hover and definition resolve
declarations in the current file. Because the server is the
compiler, it improves with every compiler release — there is no
separate tool version to keep in step.
