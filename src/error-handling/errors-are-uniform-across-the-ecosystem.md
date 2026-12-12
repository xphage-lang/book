# Errors are uniform across the ecosystem

This shape is not just for your own pulses. Every fallible standard
library call follows it:

- File I/O returns `Result<_, IoError>`, and the error carries a
  `kind` you can inspect (*The Standard Library*).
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
