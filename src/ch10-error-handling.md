# Error Handling

XPhage has no exceptions and no null. Absence is `Option<T>`; failure is `Result<T, E>`. The `?` operator propagates an error to the caller in one character.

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

Every fallible standard library call follows this shape — file I/O returns `Result<_, IoError>`, JSON parsing returns `Result<Json, JsonError>` — so error handling is uniform across the ecosystem.
