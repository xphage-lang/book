# Generic Types

Generic pulses, forges and enums are first-class, with explicit type arguments and nexus bounds.

```xphage
{{#include ../examples/20-generics.xp}}
```

Combined with nexus bounds (`<T: Animal>` from Chapter 6), generics give you abstraction with no runtime cost.
