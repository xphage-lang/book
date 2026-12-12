# The checker enforces it

The compiler checks the model, and teaches when it objects:

```xphage
{{#include ../../examples/31-ownership-move.xp}}
```

```text
42
2
2
```

`total` borrows `scores` read-only, so `scores` is still yours
afterwards. `consume` takes it with `own` — that *moves* it, and
using `scores` after the call is error **XP3001** (use of moved
value), with help text suggesting `ref`, a copy, or a fresh
value. Borrowing the same variable twice in one call where one
borrow is `mut_ref` is **XP3002**, and mutating through a
read-only `ref` parameter is **XP3003**. Scalars (`int`, `float`,
`bool`, `char`) copy and never move. Run `xphage --explain
XP3001` for the long-form explanation of any code.
