# Nexuses: Shared Behaviour

A `nexus` is a trait: it declares methods, and `impl Nexus for Type` provides them. A nexus method may carry a default body that impls can override. Generic functions can require a nexus bound.

```xphage
{{#include ../examples/07-nexus-trait.xp}}
```

Inside `nexus` and `impl` blocks, methods omit the `pulse` keyword and `self` is implicit.
