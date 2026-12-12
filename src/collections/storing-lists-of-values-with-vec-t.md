# Storing lists of values with `Vec<T>`

A vector is an ordered, growable list. You create one with `spawn`,
add elements with `push`, and read them back by index with `get`:

```xphage
{{#include ../../examples/10-vec.xp}}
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
