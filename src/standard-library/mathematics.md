# Mathematics

The `math` module wraps the usual floating-point functions and adds
integer helpers and constants such as `PI`:

```xphage
{{#include ../../examples/13-math.xp}}
```

Randomness is explicit-state and seeded — `rng_new(42)` always
produces the same sequence, so tests stay reproducible. Statistics
helpers return `Option`: the mean of no values is absence, not zero.

```xphage
{{#include ../../examples/27-math-rng.xp}}
```
