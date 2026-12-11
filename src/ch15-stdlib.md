# The Standard Library

You link modules by name with `~link`; each speaks the same language:
absence is `Option`, failure is `Result` (Chapter 10).

## Strings

The `string` module provides `str_*` free functions — trim, case,
search, replace, split and join:

```xphage
{{#include ../examples/12-string.xp}}
```

The `|>` pipeline passes a value through functions left to right:
`"  hello  " |> str_trim |> str_upper` is `"HELLO"`. Parsing is
fallible, so it returns `Result`:

```xphage
{{#include ../examples/25-string-parse.xp}}
```

## Mathematics

The `math` module wraps the usual floating-point functions and adds
integer helpers and constants such as `PI`:

```xphage
{{#include ../examples/13-math.xp}}
```

Randomness is explicit-state and seeded — `rng_new(42)` always
produces the same sequence, so tests stay reproducible. Statistics
helpers return `Option`: the mean of no values is absence, not zero.

```xphage
{{#include ../examples/27-math-rng.xp}}
```

## Files and I/O

Fallible `io` calls return `Result<_, IoError>`; the error's `kind`
tells you what went wrong, and `io_error_kind_name` renders it:

```xphage
{{#include ../examples/14-io-files.xp}}
```

## Operating system

The `os` module reports the platform and architecture, reads and
sets environment variables (`Option` for lookups, `Result` for
writes), and runs commands with `os_exec`, returning the exit code:

```xphage
{{#include ../examples/15-os.xp}}
```

## JSON

Chapter 2 met `json`: `json_parse` returns `Result<Json, JsonError>`,
accessors return `Option`, `json_stringify_pretty` sorts keys.
Building is the mirror image, from `json_object_empty()`:

```xphage
{{#include ../examples/28-json-build.xp}}
```

## Collection helpers

Beyond the built-in collections (Chapter 9), the `collections`
module adds sorting and set algebra:

```xphage
{{#include ../examples/26-collections-helpers.xp}}
```

## Networking

The `net` module provides TCP and UDP sockets, an HTTP client and
server, and TLS/HTTPS with verification on by default:

```xphage
{{#include ../examples/17-net-http.xp}}
```

A full TCP loopback exchange is ordinary `Result`-returning code:

```xphage
{{#include ../examples/18-net-tcp-loopback.xp}}
```

## Core

The `core` module provides `Option`, `Result`, ordering helpers,
`Default`/`Clone`/`Display`/`Debug` nexuses, checked numeric helpers
and `fmt_*` formatting — the vocabulary the rest of the library speaks.
