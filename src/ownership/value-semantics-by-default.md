# Value semantics by default

Start from the simple case. When you bind a value with `atom` or `shadow`,
that binding holds the value. Passing a plain value to a pulse passes the
value; there is no hidden sharing for you to reason about, and containers
are bounds-checked, so an out-of-range index is caught rather than reading
whatever memory happens to be next door.

The interesting question is what happens at function boundaries, where a
callee might want to read a large value without taking it, change it in
place, or take it over entirely. XPhage makes you say which, in the
signature, with one of three qualifiers:

| Qualifier | Meaning |
|---|---|
| `own T` | Takes ownership — the value is yours |
| `ref T` | Read-only borrow |
| `mut_ref T` | Mutable borrow — changes are visible to the caller |
