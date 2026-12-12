# Control flow: `if`, `elif` and `else`

```xphage
{{#include ../../examples/04-if-elif-else.xp}}
```

```text
95 -> A
85 -> B
75 -> C
40 -> F
sunny but not warm
```

The condition after `if` must be a `bool`; XPhage does not treat numbers or strings as truthy. `elif` chains further conditions, and `else` catches everything left over. Boolean operators are `&&` (and), `||` (or) and `!` (not), as in `sunny && !warm`.

Because each branch of `grade` returns, the first matching condition wins and the rest are never evaluated — a clean way to express a ladder of thresholds.
