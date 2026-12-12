# Closures and Function Values

A pulse is a value. You can bind one to a name, pass
it to another pulse, return it, and store it — and you can write
one inline as a *closure*:

```xphage
{{#include ../examples/29-closures.xp}}
```

```text
42
20
42
11
1
2
0
14
```

In this chapter:

- [The function type: `pulse(T) -> U`](closures/the-function-type-pulse-t-u.md)
- [Captures are snapshots](closures/captures-are-snapshots.md)
- [Returning closures](closures/returning-closures.md)
