# Enums and Pattern Matching

Enum variants can carry payloads. `probe` matches on a value and each `diverge` arm binds the payload — pattern matching with exhaustiveness the compiler can check.

```xphage
{{#include ../examples/08-enum-probe.xp}}
```
