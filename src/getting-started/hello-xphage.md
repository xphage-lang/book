# Hello, XPhage!

Create `main.xp`:

```xphage
{{#include ../../examples/01-hello.xp}}
```

Run it:

```sh
xphage main.xp
```

```text
Hello, XPhage!
Welcome, Nahid — it is 2026.
2 + 3 = 5
```

`beam` prints a line. An f-string, `f"..."`, interpolates any expression inside `{ }`.

For a quick script, `pulse main` is optional: top-level statements
run directly, in order, as the program's entry point. Declarations
such as `pulse` definitions sit alongside them, ready to call:

```xphage
{{#include ../../examples/36-hello-top-level.xp}}
```

```text
Hello, world!
Hello, XPhage!
```

Reach for an explicit `pulse main` as a program grows — it names
the entry point, can return an exit code with `pulse main() -> int`,
and is the form projects and libraries use.

To build a native binary instead of running immediately:

```sh
xphage build main.xp
```
