# Associated functions and `Self`

Not every pulse in an `impl` block operates on a value. A pulse with no
`self` parameter is an *associated function*: it belongs to the type
itself, and you call it through the type's name with `::`.

```xphage
{{#include ../../examples/57-associated-functions.xp}}
```

```text
42
0
```

`Counter::starting_at(40)` and `Counter::zero()` are constructors in
all but name — they build a `Counter` from nothing, or from a starting
value, and hand it back. Named constructors like these read better than
a bare `spawn` at every call site, because the name says which kind of
value you are getting: a counter at zero, a counter starting at forty.

## `Self`

Inside an `impl`, `Self` means the type being implemented. Writing
`-> Self` instead of `-> Counter`, and `spawn Self { ... }` instead of
`spawn Counter { ... }`, keeps the block correct if the type is renamed
or moved into a realm — `Self` always resolves to the type's full,
realm-qualified name.

Methods and associated functions divide an `impl` block by one question:
does this need an existing value? If yes, it takes `self` and is called
with a dot — `c.bumped()`. If no, it is associated and is called with
`::` — `Counter::zero()`. Constructors, factory pulses and type-level
helpers are associated; everything that reads or transforms a value is
a method.
