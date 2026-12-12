# Control flow: loops

```xphage
{{#include ../../examples/05-loops.xp}}
```

```text
sum 0..5 = 10
odd sum up to 7 = 16
i = 1
i = 2
i = 3
```

`for i in 0..5` iterates over a half-open range: 0, 1, 2, 3, 4 — the start is included, the end is not, so `0..5` has exactly five values and the sum is 10. Half-open ranges match how indexes work, which you will appreciate when looping over collections in *Common Collections*.

`while` repeats for as long as its condition holds. Inside a loop, `continue` skips to the next iteration and `break` leaves the loop entirely. The `while` example uses both: even numbers are skipped with `continue`, and once `n` passes 7 the loop breaks, leaving the odd sum 1 + 3 + 5 + 7 = 16.
