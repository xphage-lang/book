# Strings

The `string` module provides `str_*` free functions — trim, case,
search, replace, split and join:

```xphage
{{#include ../../examples/12-string.xp}}
```

The `|>` pipeline passes a value through functions left to right:
`"  hello  " |> str_trim |> str_upper` is `"HELLO"`. Parsing is
fallible, so it returns `Result`:

```xphage
{{#include ../../examples/25-string-parse.xp}}
```
