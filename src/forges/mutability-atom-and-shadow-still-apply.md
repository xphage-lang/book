# Mutability: `atom` and `shadow` still apply

Notice the bindings. `alice` is a `shadow`, so her fields may change:
`alice.score += 5` raises her score from 80 to 85, and the last line of
output confirms it. `bob` is an `atom`; his fields are read but never
written. The mutability rule from *Common Programming Concepts* applies to the whole value, not
just to simple variables — declare the binding `shadow` when you intend to
change fields, and `atom` when you do not.
