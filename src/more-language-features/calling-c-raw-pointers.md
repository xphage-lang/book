# Calling C: raw pointers

`extern "C"` declarations call C-ABI functions directly — a C
library, a Rust `cdylib`, your own shim — linked with `-L`/`-l`.
Raw pointer types spell the boundary: `*mut T` and `*const T` in
signatures, locals and returns. Any pointer converts to
`*mut void`, `cast` reinterprets between pointers and integers,
`&variable` takes a local's address for out-parameters such as
`sqlite3_open(name, &db)`, and `*p` reads through a typed pointer:

```xphage
{{#include ../../examples/35-ffi-pointers.xp}}
```

```text
0
2718
```

Pointers compare with `==` and friends; offsetting one is an
explicit integer cast, so the byte arithmetic stays visible:
`cast(cast(p, int) + 8, *mut void)`. A raw pointer carries no
lifetime tracking — freeing what you allocated, exactly once, is
yours, as in C.
