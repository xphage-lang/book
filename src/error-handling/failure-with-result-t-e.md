# Failure with `Result<T, E>`

A `Result<T, E>` is either `Result.Ok(value)` or `Result.Err(error)`.
Division is the classic example: dividing by zero has no meaningful
answer, so `divide` returns the reason as its error value instead of
pretending.
