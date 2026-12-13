# Formatting with `xphage fmt`

`xphage fmt` rewrites source files in the standard library
style: semicolon-less, four-space indentation from brace depth,
normalized spacing. Strings, character literals, f-strings and
comments are preserved exactly as written — the formatter never
reformats inside them.

```sh
xphage fmt main.xp          # format in place
xphage fmt --check main.xp  # report only; exits 1 if unformatted
```

Formatting is idempotent — formatting a formatted file changes
nothing — so `--check` is safe to run in CI, and the standard
library itself is kept formatted this way. With no file
arguments, `fmt` reads standard input and writes the formatted
result to standard output, which is how editors drive it.
