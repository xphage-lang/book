# Files and I/O

Fallible `io` calls return `Result<_, IoError>`; the error's `kind`
tells you what went wrong, and `io_error_kind_name` renders it:

```xphage
{{#include ../../examples/14-io-files.xp}}
```
