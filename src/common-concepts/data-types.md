# Data types

The core types are `int` (64-bit), `float` (64-bit), `bool`, `str` and `char`. A `str` is written with double quotes and a `char` — a single character — with single quotes, as in `'X'`.

Arithmetic follows the types. Dividing two `int`s gives an `int`, discarding the fraction, and `%` gives the remainder: `7 / 2` is `3` and `7 % 2` is `1`. Dividing two `float`s keeps the fraction: `7.0 / 2.0` is `3.5`. Comparisons such as `42 > 10` produce a `bool`.

Conversions are explicit. There is no silent narrowing or widening; `cast(3.9, int)` is how you say "yes, I really want the integer part", and it gives `3`. When you need exact widths — for file formats, protocols or interfacing with other systems — sized numerics such as `i32`, `u64` and `f32` are available, and `sizeof` reports a type's size in bytes:

```xphage
{{#include ../../examples/23-sized-numerics.xp}}
```

```text
i32=42 u64=1000000 f32=1.5
sizeof(int)=8 sizeof(i32)=4
char: X
```

Module-level string constants use `global`. They are visible in every pulse in the file, which makes them handy for names and labels your whole program shares:

```xphage
{{#include ../../examples/24-constants.xp}}
```

```text
XPhage — From Silicon to the Stars
```
