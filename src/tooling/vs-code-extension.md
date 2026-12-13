# Editor support: the VS Code extension

The official [VS Code extension](https://github.com/xphage-lang/vscode-xphage)
brings XPhage into Visual Studio Code:

- Syntax highlighting for `.xp`, `.xh`, `.xui` and `.xp0` files,
  including f-strings and `~link`.
- Live diagnostics, completion, hover and go-to-definition,
  driven by `xphage lsp`.
- Document formatting through `xphage fmt`.
- Snippets for `pulse main`, `forge`, `probe`, `~link` and Echo.

The extension drives the `xphage` compiler binary rather than
bundling one, so install the compiler first — with
[xforge](../getting-started/installation.md), for example — and
keep it on your `PATH`, or point the `xphage.path` setting at
the binary. If the binary cannot be found, the extension says so
clearly and highlighting and snippets keep working.

The extension is not on the VS Code Marketplace yet. Install it
from the `.vsix` package — download the `vscode-xphage-vsix`
artifact from the repository's latest CI run, or build it with
`npm ci && npm run package` — then run
`code --install-extension vscode-xphage-0.1.0.vsix`, or use
**Install from VSIX...** in the Extensions view. The
[repository README](https://github.com/xphage-lang/vscode-xphage)
carries the full steps.

One version note: diagnostics, completion, hover, definition
and formatting need **XPhage compiler 0.1.3 or newer**, because
they drive `xphage lsp` and `xphage fmt`. With an older compiler
on your `PATH`, highlighting and snippets still work.
