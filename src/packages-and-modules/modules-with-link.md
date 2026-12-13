# Modules with `~link`

Standard library modules are linked by name, one line per module, at the
top of the file:

```xphage
~link "string"
~link "json"
~link "net"
```

You have already used this: *Project: A Score Tracker* linked `"json"`
to get `json_parse` and friends, and *Enums and Pattern Matching*
linked `"core"` for `Option` and `Result`. Linking is explicit on
purpose — a reader can see, from the first lines of a file, which parts
of the standard library the program depends on.

## The modules

| Module | What it brings |
|---|---|
| `core` | `Option`, `Result` and their helpers |
| `string` | `str_*` text helpers |
| `math` | Mathematical pulses and random numbers |
| `io` | Files, console and paths |
| `os` | Platform, process, environment and time |
| `collections` | Typed helpers over `Vec`, `Map` and `Set` |
| `json` | JSON parsing and serialising |
| `csv` | CSV reading and writing |
| `regex` | Regular expressions |
| `datetime` | Dates, times and durations |
| `net` | TCP, UDP, HTTP and WebSocket |
| `crypt` | Hashing, encryption and encoding |
| `task` | Threads, channels and Echoes |
| `gfx` | Windows and drawing |

Link only what the file uses. Each `~link` is a promise the reader can
audit. *The Standard Library* tours what those modules provide, module
by module.

Packages you add with XPM are linked the same way — `~link "cli"`
brings in the official `cli` package exactly as `~link "json"` brings
in the standard library. One mechanism, whether the code shipped with
the compiler or arrived from the registry.
