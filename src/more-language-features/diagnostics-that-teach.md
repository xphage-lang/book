# Diagnostics that teach

Compiler errors carry a stable code, a source span with carets, and
help text:

```text
error[XP2001]: cannot find value `missing_name` in this scope
  --> main.xp:2:10
  |
2 |     beam missing_name
  |          ^^^^^^^^^^^^
```

The code is stable enough to search for, the span points at the
exact name, and the help text explains the fix. For the long
form — what the error means, a minimal example, and how to fix
it — ask the compiler:

```sh
xphage --explain XP3001   # use of moved value, in full
xphage --explain          # list every explainable code
```

Diagnostics are part of the medium-learning-curve promise: the
compiler teaches rather than blocks.
