# Error Handling

Programs fail in ordinary ways: a user id that does not exist, a
division by zero, a file that is not there. XPhage has no exceptions
and no null, so these situations cannot hide. Absence is `Option<T>`;
failure is `Result<T, E>`. Both are ordinary values, and the compiler
makes you decide what happens in each case.

## Absence with `Option<T>`

An `Option<T>` is either `Option.Some(value)` or `Option.None`. A
pulse that might not find what it was asked for says so in its return
type, and callers handle both arms with `probe`:

- `find_user(1)` returns `Option.Some("Ada")`.
- `find_user(9)` returns `Option.None` — not an empty string, not a
  crash, just an honest "not there".

When a default makes sense, `option_unwrap_or` collapses the option
to a plain value: the example prints `guest` for the missing user.
When it does not, `probe` keeps the two cases separate and explicit.

## Failure with `Result<T, E>`

A `Result<T, E>` is either `Result.Ok(value)` or `Result.Err(error)`.
Division is the classic example: dividing by zero has no meaningful
answer, so `divide` returns the reason as its error value instead of
pretending.

## Propagating errors with `?`

Handling every error on the spot would bury the real logic. The `?`
operator propagates an error to the caller in one character:
`divide(a, b)?` either yields the quotient or returns the `Err` from
the enclosing pulse immediately. That is how `divide_twice` stays two
lines long while still reporting `division by zero` faithfully.

Here is the whole picture in one program:

```xphage
{{#include ../examples/09-option-result.xp}}
```

```text
found Ada
user 9 or guest: guest
ok: 5
error: division by zero
ok: 4
error: division by zero
```

Notice the last two lines: `divide_twice(100, 5)` succeeds through
both divisions, while `divide_twice(100, 0)` fails at the first `?`
and never reaches the second call. The error travels up unchanged,
and `show_result` — the one place that decides how errors are
presented — prints it.

## Errors are uniform across the ecosystem

This shape is not just for your own pulses. Every fallible standard
library call follows it:

- File I/O returns `Result<_, IoError>`, and the error carries a
  `kind` you can inspect (Chapter 15).
- JSON parsing returns `Result<Json, JsonError>`; accessors into a
  parsed document return `Option`, because a key may simply be absent.
- Environment lookups return `Option`, because a variable may not be
  set.
- Network calls return `Result<_, IoError>`, so a refused connection
  is handled exactly like a missing file.

Learn `probe`, `?` and `option_unwrap_or` once, and you can read the
error handling of every XPhage program — including the official
packages. That uniformity is deliberate: errors are part of a pulse's
type, visible in its signature, never a surprise at runtime.
