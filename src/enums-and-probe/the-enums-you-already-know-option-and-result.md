# The enums you already know: `Option` and `Result`

You met the two most important enums in *Project: A Score Tracker*. `Option<T>` is `Some`
with a payload or `None` without; `Result<T, E>` is `Ok` with a value or
`Err` with an error. They come from the `core` module, and everything you
have just learned applies to them:

```xphage
{{#include ../../examples/09-option-result.xp}}
```

```text
found Ada
user 9 or guest: guest
ok: 5
error: division by zero
ok: 4
error: division by zero
```

`find_user` returns `Option<str>` — `Option.Some("Ada")` for a known id,
`Option.None` otherwise — and the caller probes it. `divide` returns
`Result<int, str>`, carrying either the quotient or the reason it cannot
produce one. `show_result` probes a `Result` in one place so every caller
reports success and failure the same way.

Two helpers deserve a mention. `option_unwrap_or(value, fallback)` gives
you the payload of a `Some`, or the fallback for `None` — handy when a
sensible default exists, as with `"guest"`. And the `?` operator, seen in
`divide_twice`, propagates failure to the caller: `divide(a, b)?` yields
the `Ok` payload, or returns the `Err` from `divide_twice` immediately.
*Error Handling* is devoted to error handling; the seed of it is here, and it is
just enums all the way down.
