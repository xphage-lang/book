# More Language Features

## Module state with `flux`, events with `emit` / `absorb`

`flux` is the language's module-level mutable state. `absorb` registers a handler for a named event; `emit` fires it.

```xphage
{{#include ../examples/21-flux-events.xp}}
```

```text
purchase: book (count 1)
purchase: pen (count 2)
```

## Constants with `global`

```xphage
{{#include ../examples/24-constants.xp}}
```

## Sized numerics and `char`

Beyond `int` and `float`, exact widths are available — `i8`–`i64`, `u8`–`u64`, `isize`, `usize`, `f32`, `f64`, `byte` — with explicit `cast` conversions and `sizeof`.

```xphage
{{#include ../examples/23-sized-numerics.xp}}
```

## Talking to the system

`proc` captures a shell command's output, `bypass` runs one, `chronos` sleeps, and `env.NAME` reads an environment variable. For fallible, programmatic access the `os` module returns `Option`/`Result` (Chapter 15).

```xphage
{{#include ../examples/22-system.xp}}
```

## Diagnostics that teach

Compiler errors carry a stable code, a source span with carets, and help text:

```text
error[XP2001]: cannot find value `missing_name` in this scope
  --> main.xp:2:10
  |
2 |     beam missing_name
  |          ^^^^^^^^^^^^
```

## Style

Semicolons are fully optional. The house style is one statement per line, braces delimiting blocks, `atom` by default and `shadow` only for real mutation.
