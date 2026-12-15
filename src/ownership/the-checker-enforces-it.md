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
allowed. Since v0.2.4 (Phase 1 of the Lysogen Memory Model)
the checker also tracks alias, provenance and escape with
per-pulse summaries: a `ref` cannot be upgraded to `mut_ref`,
partial moves (`take(h.items)`) invalidate only that place,
and mutating a container while iterating it — or using a
borrow after its origin moved — is **XP3008**. This is deeper
memory safety, honestly still not a full lifetime proof. Scalars (`int`, `float`,
`bool`, `char`) copy and never move. Run `xphage --explain
XP3001` for the long-form explanation of any code.

Since v0.2.5 (Phase 2 of the Lysogen Memory Model) you can
also group short-lived aggregates in a **capsule** — an arena
region released in bulk at the end of the block:

```xphage
pulse main() -> int {
    shadow total = 0
    capsule scratch {
        atom users = spawn Vec<str> {}
        users.push("nahid")
        users.push("aeon")
        shadow body = users[0] + "+" + users[1]
        beam body
        total = body.len()
    }
    beam total
    return 0
}
```

```text
nahid+aeon
10
```

Aggregates allocated inside the capsule are freed together
when it exits — including through `break`, `continue`, or a
scalar `return`. Scalars and output cross the boundary freely,
but an aggregate itself may not escape: assigning it to an
outer variable, returning it, or pushing it into an outer
container is error **XP3009**, with help text suggesting you
extract a scalar, copy the bytes out (`out += body`), or move
the capsule outward. The name after `capsule` is documentation
only, and there are still no lifetime annotations to write.
`xphage --allocation-report file.xp` shows how the compiler
classified every aggregate binding. This is region ownership,
honestly still not a full lifetime proof.
