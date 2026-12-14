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
read-only `ref` parameter is **XP3003**. Since v0.2.2 a borrow
also cannot be *stored*: `ref`/`mut_ref` are boundary/binding
qualifiers only, so forge fields, enum payloads, globals,
generic arguments (`Vec<ref int>`), tuple elements and nested
parameter/return types cannot hold them — that is **XP3007**,
and moving a local `ref`/`mut_ref` binding into `own` is
XP3006, on every backend. Stored `own`, boundary borrows, local
ref bindings and function types taking/returning `ref` remain
allowed. This is deeper memory safety, honestly still not a
full lifetime/aliasing proof. Scalars (`int`, `float`,
`bool`, `char`) copy and never move. Run `xphage --explain
XP3001` for the long-form explanation of any code.
