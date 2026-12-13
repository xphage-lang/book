# Absence with `Option<T>`

An `Option<T>` is either `Option.Some(value)` or `Option.None`. A pulse
that might not find what it was asked for says so in its return type,
and callers handle both arms with `probe`:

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

`find_user(1)` returns `Option.Some("Ada")`. `find_user(9)` returns
`Option.None` — not an empty string, not a crash, just an honest "not
there". Because the return type is `Option<str>` rather than `str`,
every caller must decide what absence means before using the value;
there is no path where a missing user silently becomes a name.

When a default makes sense, `option_unwrap_or` collapses the option to
a plain value: the example prints `guest` for the missing user. When it
does not, `probe` keeps the two cases separate and explicit. And when
absence should simply travel upward to the caller, `?` propagates
`Option.None` the same way it propagates `Result.Err`.
