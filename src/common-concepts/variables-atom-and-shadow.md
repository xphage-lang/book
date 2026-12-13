# Variables: `atom` and `shadow`

An `atom` never changes; a `shadow` can. Prefer `atom` — say `shadow` only when you mean mutation. That one keyword makes intent visible at a glance: when you read `shadow`, you know to watch for later assignments.

```xphage
{{#include ../../examples/02-variables-and-types.xp}}
```

```text
score=42 ratio=3.14 language=XPhage
ready=true initial=X count=2
int division 7 / 2 = 3, remainder 7 % 2 = 1
float division 7.0 / 2.0 = 3.5
cast(3.9, int) = 3
comparison 42 > 10 is true
```

A few things to notice:

- Type annotations use a colon: `atom score: int = 42`. When the type is obvious from the value, as with `shadow count = 0`, you may leave it out and let the compiler infer it.
- `count += 1` and `count = count + 1` do the same job; the compound form is simply shorter.
- `beam` prints a line, and an f-string such as `f"score={score}"` interpolates any expression inside `{ }` — a variable, an arithmetic expression, even a comparison.
- Semicolons are optional. One statement per line is the house style, and the braces delimiting blocks keep the structure clear.

## The binding keywords at a glance

| Keyword | Where | Changes? |
|---|---|---|
| `atom` | Inside a pulse | No — immutable |
| `shadow` | Inside a pulse | Yes — mutable |
| `const` | Module or realm level | No — a typed number or bool constant |
| `global` | Module level | No — a string constant |
| `flux` | Module level | Yes — shared module state |

Reach for `atom` first. Move to `shadow` when a value genuinely
changes, and to `flux` only when state must live outside any one pulse
— *More Language Features* covers `flux` and events in full.
