# Modules with `~link`

Standard library modules are linked by name, one line per module, at the top of the file:

```xphage
~link "string"
~link "json"
~link "net"
```

You have already used this: *Project: A Score Tracker* linked `"json"` to get `json_parse` and friends, and *Enums and Pattern Matching* linked `"core"` for `Option` and `Result`. Linking is explicit on purpose — a reader can see, from the first lines of a file, which parts of the standard library the program depends on. *The Standard Library* tours what those modules provide.
