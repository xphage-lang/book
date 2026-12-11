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
