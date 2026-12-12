# Propagating errors with `?`

Handling every error on the spot would bury the real logic. The `?`
operator propagates an error to the caller in one character:
`divide(a, b)?` either yields the quotient or returns the `Err` from
the enclosing pulse immediately. That is how `divide_twice` stays two
lines long while still reporting `division by zero` faithfully.

Here is the whole picture in one program:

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

Notice the last two lines: `divide_twice(100, 5)` succeeds through
both divisions, while `divide_twice(100, 0)` fails at the first `?`
and never reaches the second call. The error travels up unchanged,
and `show_result` — the one place that decides how errors are
presented — prints it.
