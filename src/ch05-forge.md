# Using Forges to Structure Data

A `forge` is XPhage's struct: named fields with defaults, created with `spawn`, with methods added through `impl`.

```xphage
{{#include ../examples/06-forge-struct.xp}}
```

```text
Alice (score 80)
alice needs 20 more points
bob: Bob, score 0, admin false
alice score now 85
```

Forge fields are separated by whitespace and newlines, not commas. Fields you omit take their defaults.
