# Understanding Ownership

XPhage is built on **ownership without the pain**: value semantics by default, explicit borrowing at function boundaries, and a compiler that teaches rather than blocks.

Three qualifiers describe how a value crosses a boundary:

| Qualifier | Meaning |
|---|---|
| `own T` | Unique ownership — the value is yours |
| `ref T` | Read-only borrow |
| `mut_ref T` | Mutable borrow |

```xphage
{{#include ../examples/19-ownership-ref.xp}}
```

A `mut_ref` parameter can change the caller's value; a `ref` parameter can only read it. The signature tells the whole story — no hidden aliasing, no surprise mutation.
