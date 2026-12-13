# Constants: `const` and `global`

Some values never change, and XPhage lets you say so. `const` declares a
typed constant — a number or a bool with a name — and `global` declares
a module-level string constant:

```xphage
{{#include ../../examples/58-constants.xp}}
```

```text
Score Tracker
max=100 pi=3.14159 debug=false
pass
```

Name your limits, thresholds and fixed text once, and refer to the name
everywhere instead of repeating the literal. When the pass mark changes,
it changes in one place, and every pulse that reads `PASS_MARK` agrees.

## Choosing between them

| Declaration | Holds | Use it for |
|---|---|---|
| `const MAX_SCORE: int = 100` | A typed number or bool | Limits, thresholds, mathematical constants, feature flags |
| `global APP_NAME = "Score Tracker"` | A string | Application names, taglines, fixed labels |
| `atom` | Any value, inside a pulse | A local value that never changes |
| `flux` | Module-level mutable state | State that genuinely changes while the program runs |

Constants are visible in every pulse in the file, and a realm can hold
its own — `Geometry::PI` from the *Realms* chapter is a `const` living
inside a namespace, reached by path like any other member.
