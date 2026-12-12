# Captures are snapshots

A closure *captures* the bindings it uses from its surroundings —
by value, at the moment the closure is created. In the example,
`add_base` captures `base` when it is `10`; setting `base = 99`
afterwards does not change what `add_base(1)` returns (`11`).

If a closure mutates a captured `shadow`, that mutation persists
inside the closure across calls — the counter `inc` returns `1`,
then `2` — and copies of the closure share that state. But the
outer binding is never touched: after both calls, `c` is still
`0`. There are no dangling references and no aliasing surprises:
a closure owns its snapshot, exactly like every other value in
XPhage (*Understanding Ownership*).
