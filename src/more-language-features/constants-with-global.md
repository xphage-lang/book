# Constants with `global`

For values that never change, `global` declares a module-level
string constant, visible in every pulse:

```xphage
{{#include ../../examples/24-constants.xp}}
```

Name your application, tagline and other fixed text once, and refer
to the name everywhere instead of repeating the literal.
