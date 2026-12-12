# Sized numerics and `char`

Beyond `int` and `float`, exact widths are available — `i8`–`i64`,
`u8`–`u64`, `isize`, `usize`, `f32`, `f64`, `byte` — with explicit
`cast` conversions and `sizeof`. Reach for them when a format, a
protocol or a file layout dictates the width:

```xphage
{{#include ../../examples/23-sized-numerics.xp}}
```

Conversions are explicit `cast(value, type)` calls, so a narrowing
or widening is always visible in the source. A `char` literal uses
single quotes, as `'X'` shows.
