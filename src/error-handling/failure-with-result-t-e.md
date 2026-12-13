# Failure with `Result<T, E>`

A `Result<T, E>` is either `Result.Ok(value)` or `Result.Err(error)`.
Division is the classic example: dividing by zero has no meaningful
answer, so `divide` returns the reason as its error value instead of
pretending.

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

Read the example from the bottom up. `show_result` probes a result and
handles both arms — the success value and the error travel in the same
type, so a caller cannot use the value without first acknowledging the
failure case. `divide_twice` shows the `?` operator: `divide(a, b)?`
unwraps the `Ok` value, or returns the `Err` from `divide_twice`
immediately, which is why `divide_twice(100, 0)` reports the same
`"division by zero"` without a nested probe.

The error type `E` is yours to choose. A `str` message suits small
programs; larger ones define an enum of error kinds, as the standard
library does with `IoError` and `JsonError`, so callers can probe the
kind and react precisely. Either way, failure is a value in the type
signature — visible to every reader, handled by every caller.
