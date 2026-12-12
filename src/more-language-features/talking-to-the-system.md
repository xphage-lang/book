# Talking to the system

`proc` captures a shell command's output, `bypass` runs one,
`chronos` sleeps, and `env.NAME` reads an environment variable. For
fallible, programmatic access the `os` module returns
`Option`/`Result` (*The Standard Library*):

```xphage
{{#include ../../examples/22-system.xp}}
```

These are the quick, script-like tools; when a failure must be
handled rather than assumed away, prefer the `os` and `io` modules.
