# Operating system

The `os` module reports the platform and architecture, reads and
sets environment variables (`Option` for lookups, `Result` for
writes), and runs commands with `os_exec`, returning the exit code:

```xphage
{{#include ../../examples/15-os.xp}}
```
