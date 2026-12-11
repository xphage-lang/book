# The Standard Library

## Strings

```xphage
{{#include ../examples/12-string.xp}}
```

The `|>` pipeline passes a value through functions left to right: `"  hello  " |> str_trim |> str_upper` is `"HELLO"`.

## Mathematics

```xphage
{{#include ../examples/13-math.xp}}
```

## Files and I/O

```xphage
{{#include ../examples/14-io-files.xp}}
```

## Operating system

```xphage
{{#include ../examples/15-os.xp}}
```

## JSON

Chapter 2 already met `json`: `json_parse`, Option-returning accessors, and `json_stringify_pretty` with sorted keys.

## Networking

```xphage
{{#include ../examples/17-net-http.xp}}
```

```xphage
{{#include ../examples/18-net-tcp-loopback.xp}}
```

The `net` module provides TCP and UDP sockets, an HTTP client and server, and TLS/HTTPS with certificate verification on by default.

## Parsing strings

```xphage
{{#include ../examples/25-string-parse.xp}}
```

## Collection helpers

```xphage
{{#include ../examples/26-collections-helpers.xp}}
```

## Random numbers and statistics

The `math` module's `Rng` is explicit-state and seeded — the same seed always produces the same sequence, which makes tests reproducible.

```xphage
{{#include ../examples/27-math-rng.xp}}
```

## Building JSON

```xphage
{{#include ../examples/28-json-build.xp}}
```

## Core

The `core` module provides `Option`, `Result`, ordering helpers, `Default`/`Clone`/`Display`/`Debug` nexuses, checked numeric helpers and `fmt_*` formatting — the vocabulary the rest of the standard library speaks.
