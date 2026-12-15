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

## FFI contracts

An `extern` pulse can declare its boundary with a contract
clause — nullability, buffer length, ownership, who frees,
thread-safety, and callback lifetime:

```xphage
extern "C" pulse read_buf(p: *mut u8, n: int) -> int
    contract { nonnull(p) length(p, n) owner(caller)
               free(none) thread(safe) callback(scoped) }
```

The compiler validates the contract (error XP3017 for a
malformed clause or a call that provably violates it, such as
passing literal null into `nonnull`), and a pointer or
callback extern with no contract warns XP3018.
`xphage --unsafe-report` shows contract coverage per file and
trust zone.

When foreign code *stores* a callback (`callback(stored)`),
guard its lifetime with the `ffi` module: hand over
`ffi_callback_fn(guard)`, and after `ffi_callback_revoke(guard)`
a late call returns -1 without running your work. A contract
cannot verify the foreign implementation itself — it makes the
boundary declared, checked where provable, and auditable.
