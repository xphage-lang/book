# Common Collections

Most programs need to hold more than one value at a time. XPhage builds
three collections into the language itself — `Vec<T>`, `Map<K, V>` and
`Set<T>` — so you never need a package just to keep a list. They are
generic (Chapter 11): a `Vec<int>` holds integers, a `Vec<str>` holds
strings, and the compiler checks every element you put in.

## Storing lists of values with `Vec<T>`

A vector is an ordered, growable list. You create one with `spawn`,
add elements with `push`, and read them back by index with `get`:

```xphage
{{#include ../examples/10-vec.xp}}
```

```text
len = 3
first = 92, last = 95
total = 275
popped = 95, len now 2
empty? false
Ada and Grace
```

A few things to notice:

- The binding is a `shadow`, because `push` and `pop` mutate the
  vector. An `atom` would promise the compiler — and the reader — that
  the value never changes.
- `len()` reports how many elements are stored, and `is_empty()`
  answers the common question directly instead of comparing to zero.
- `pop()` removes and returns the last element, shrinking the vector.
- Iteration uses an index loop over the half-open range
  `0..scores.len()`. The range stops before `len()`, so every index
  `get(i)` receives is one that exists.

Vectors of strings work exactly the same way — only the type argument
changes, as the last lines of the example show.

## Storing keys and values with `Map<K, V>`

When each value has a name, reach for a map. Keys are unique: setting
the same key again replaces its value rather than adding a second
entry.

## Storing unique values with `Set<T>`

A set keeps each value at most once. Adding a value that is already
present changes nothing, and `add` tells you whether the value was
new — handy for deduplication and membership tests.

Both appear together here, along with helpers from the `collections`
module:

```xphage
{{#include ../examples/11-map-and-set.xp}}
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
  (Chapter 10). This is the safest style when a missing key is a real
  possibility rather than a default.

`has(key)` tests membership without reading, `remove(key)` deletes an
entry, and `len()` counts what remains. Sets mirror the same ideas:
`add`, `has` and `len`.

The `collections` module adds more on top: Option-returning helpers
such as `map_get`, set algebra (`set_union`, `set_intersect`,
`set_diff`) and sorting helpers, which Chapter 15 revisits. Start with
the built-in three, and link `collections` when you need the extras.
