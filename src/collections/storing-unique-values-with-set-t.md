# Storing unique values with `Set<T>`

A set keeps each value at most once. Adding a value that is already
present changes nothing, and `add` tells you whether the value was
new — handy for deduplication and membership tests.

Both appear together here, along with helpers from the `collections`
module:

```xphage
{{#include ../../examples/11-map-and-set.xp}}
```

```text
Ada is 36
has Grace? true, has Alan? false
Alan or -1: -1
map_get Grace = 85
entries = 2
after remove, entries = 1
add xphage: true
add xphage again: false
tags len = 2, has rust? true
```

Reading a map gives you three styles, and choosing between them is a
design decision worth making deliberately:

- `get(key)` reads a value you expect to be present.
- `get_or(key, fallback)` supplies a default for the missing case, so
  the program keeps flowing — `"Alan or -1"` above.
- `map_get(map, key)` from the `collections` module returns an
  `Option`, so absence becomes a value you handle with `probe`
  (*Error Handling*). This is the safest style when a missing key is a real
  possibility rather than a default.

`has(key)` tests membership without reading, `remove(key)` deletes an
entry, and `len()` counts what remains. Sets mirror the same ideas:
`add`, `has` and `len`.

The `collections` module adds more on top: Option-returning helpers
such as `map_get`, set algebra (`set_union`, `set_intersect`,
`set_diff`) and sorting helpers, which *The Standard Library* revisits. Start with
the built-in three, and link `collections` when you need the extras.
