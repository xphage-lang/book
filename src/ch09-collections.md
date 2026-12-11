# Common Collections

`Vec<T>`, `Map<K, V>` and `Set<T>` are built in.

```xphage
{{#include ../examples/10-vec.xp}}
```

```xphage
{{#include ../examples/11-map-and-set.xp}}
```

The `collections` module adds Option-returning helpers such as `map_get`, set algebra (`set_union`, `set_intersect`, `set_diff`) and sorting helpers.
