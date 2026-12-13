# Storing keys and values with `Map<K, V>`

When each value has a name, reach for a map. A `Map<K, V>` stores values
under unique keys: setting the same key again replaces its value rather
than adding a second entry.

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

The operations to know:

| Operation | Meaning |
|---|---|
| `ages.set("Ada", 36)` | Insert, or replace the value under `"Ada"` |
| `ages.get("Ada")` | Read the value stored under a key |
| `ages.get_or("Alan", -1)` | Read, or use a default when the key is absent |
| `ages.has("Grace")` | Ask whether a key exists, as a `bool` |
| `ages.remove("Ada")` | Delete an entry |
| `ages.len()` | How many entries the map holds |

When absence is a case your program must handle explicitly rather than
default away, link `collections` and use `map_get`, which returns an
`Option` — `Option.Some(value)` or `Option.None` — ready for `probe`.
That is the same absence story as everywhere else in XPhage: the type
says the value might not be there, and the compiler makes you handle it.

Keys are most often `str`, but any comparable key type works, and the
value type is yours to choose: `Map<str, int>` for scores,
`Map<str, Vec<str>>` for grouped names, `Map<int, User>` for records by
id. Choose a map when you look values up by name; choose a `Vec` when
order and position are what matter.
