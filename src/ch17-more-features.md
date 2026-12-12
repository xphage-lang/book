# More Language Features

You have met the core of XPhage. This chapter collects the features
that round out everyday programs: module state and events,
constants, exact numeric widths, talking to the system, and the
diagnostics and style that tie it together.

## Module state with `flux`, events with `emit` / `absorb`

`flux` is the language's module-level mutable state. `absorb`
registers a handler for a named event; `emit` fires it. Together
they give a module a memory and a way to react:

```xphage
{{#include ../examples/21-flux-events.xp}}
```

```text
purchase: book (count 1)
purchase: pen (count 2)
```

Each purchase updates the `flux` counter and last-event name, then
emits `"purchase"`; the `absorb` handler reads the updated state and
reports it. Use `flux` sparingly and deliberately — shared mutable
state is powerful precisely because every pulse in the module can
see it.

## Constants with `global`

For values that never change, `global` declares a module-level
string constant, visible in every pulse:

```xphage
{{#include ../examples/24-constants.xp}}
```

Name your application, tagline and other fixed text once, and refer
to the name everywhere instead of repeating the literal.

## Sized numerics and `char`

Beyond `int` and `float`, exact widths are available — `i8`–`i64`,
`u8`–`u64`, `isize`, `usize`, `f32`, `f64`, `byte` — with explicit
`cast` conversions and `sizeof`. Reach for them when a format, a
protocol or a file layout dictates the width:

```xphage
{{#include ../examples/23-sized-numerics.xp}}
```

Conversions are explicit `cast(value, type)` calls, so a narrowing
or widening is always visible in the source. A `char` literal uses
single quotes, as `'X'` shows.

## Talking to the system

`proc` captures a shell command's output, `bypass` runs one,
`chronos` sleeps, and `env.NAME` reads an environment variable. For
fallible, programmatic access the `os` module returns
`Option`/`Result` (Chapter 15):

```xphage
{{#include ../examples/22-system.xp}}
```

These are the quick, script-like tools; when a failure must be
handled rather than assumed away, prefer the `os` and `io` modules.

## Calling C: raw pointers

`extern "C"` declarations call C-ABI functions directly — a C
library, a Rust `cdylib`, your own shim — linked with `-L`/`-l`.
Raw pointer types spell the boundary: `*mut T` and `*const T` in
signatures, locals and returns. Any pointer converts to
`*mut void`, `cast` reinterprets between pointers and integers,
`&variable` takes a local's address for out-parameters such as
`sqlite3_open(name, &db)`, and `*p` reads through a typed pointer:

```xphage
{{#include ../examples/35-ffi-pointers.xp}}
```

```text
0
2718
```

Pointers compare with `==` and friends; offsetting one is an
explicit integer cast, so the byte arithmetic stays visible:
`cast(cast(p, int) + 8, *mut void)`. A raw pointer carries no
lifetime tracking — freeing what you allocated, exactly once, is
yours, as in C.

## Diagnostics that teach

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

## Style

Semicolons are fully optional. The house style is one statement per
line, braces delimiting blocks, `atom` by default and `shadow` only
for real mutation. Write code that reads top to bottom, name things
for what they mean, and let `probe` and `?` keep error handling
visible. From here, the Appendix is your quick reference — and the
registry is where your next package comes from.
