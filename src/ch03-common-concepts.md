# Common Programming Concepts

## Variables: `atom` and `shadow`

An `atom` never changes; a `shadow` can. Prefer `atom` — say `shadow` only when you mean mutation.

```xphage
{{#include ../examples/02-variables-and-types.xp}}
```

```text
score=42 ratio=3.14 language=XPhage
ready=true initial=X count=2
int division 7 / 2 = 3, remainder 7 % 2 = 1
float division 7.0 / 2.0 = 3.5
cast(3.9, int) = 3
comparison 42 > 10 is true
```

Core types are `int` (64-bit), `float` (64-bit), `bool`, `str` and `char`, with sized numerics (`i32`, `u64`, `f32`, …) when you need exact widths. Conversions are explicit with `cast(value, Type)`.

## Functions: `pulse`

```xphage
{{#include ../examples/03-pulse-functions.xp}}
```

`pulse main() -> int` sets the process exit code, exactly as in C. A `main` with no return type exits with code 0.

## Control flow

```xphage
{{#include ../examples/04-if-elif-else.xp}}
```

```xphage
{{#include ../examples/05-loops.xp}}
```

Ranges are half-open: `0..5` is 0, 1, 2, 3, 4. `while`, `break` and `continue` work as you expect.
