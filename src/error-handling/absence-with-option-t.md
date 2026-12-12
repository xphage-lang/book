# Absence with `Option<T>`

An `Option<T>` is either `Option.Some(value)` or `Option.None`. A
pulse that might not find what it was asked for says so in its return
type, and callers handle both arms with `probe`:

- `find_user(1)` returns `Option.Some("Ada")`.
- `find_user(9)` returns `Option.None` — not an empty string, not a
  crash, just an honest "not there".

When a default makes sense, `option_unwrap_or` collapses the option
to a plain value: the example prints `guest` for the missing user.
When it does not, `probe` keeps the two cases separate and explicit.
