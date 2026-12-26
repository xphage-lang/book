# The Standard Library

Every XPhage program ships with a standard library written in XPhage
itself. You link a module by name at the top of a file:

```xphage
~link "string"
~link "json"
```

Linking is explicit and per file: a pulse is available only when its
module is linked, and the compiler tells you which `~link` to add when
you use a library pulse without it. Modules build on each other —
`net` speaks the `IoError` language of `io`, `math` and `collections`
speak the `Option`/`Result` language of `core` — so the whole library
reads as one vocabulary rather than sixteen separate ones.

## The modules

| Module | What it gives you | Chapter section |
|---|---|---|
| `core` | `Option`, `Result`, `Ordering`, checked arithmetic, formatting | [Core](standard-library/core.md) |
| `string` | Searching, slicing, splitting, parsing and encoding text | [Strings](standard-library/strings.md) |
| `math` | libm functions, statistics, seeded randomness, `Vec2`/`Vec3` | [Mathematics](standard-library/mathematics.md) |
| `collections` | Higher-order `Vec`/`Map`/`Set` helpers | [Collection helpers](standard-library/collection-helpers.md) |
| `io` | Files, directories, console I/O and paths | [Files and I/O](standard-library/files-and-i-o.md) |
| `os` | Platform, environment, processes and the clock | [Operating system](standard-library/operating-system.md) |
| `process` | Argv subprocesses: spawn, capture, timeout, kill (POSIX) | [Processes](standard-library/process.md) |
| `json` | Parsing, building, navigating and printing JSON | [JSON](standard-library/json.md) |
| `csv` | RFC 4180 reading and writing | [CSV and text encoding](standard-library/csv-and-text-encoding.md) |
| `regex` | Linear-time regular expressions | [Regular expressions](standard-library/regex.md) |
| `datetime` | UTC instants, ISO 8601 and durations | [Dates and times](standard-library/datetime.md) |
| `clock` | Monotonic instants, deadlines and precise sleep | [Clock](standard-library/clock.md) |
| `filelock` | Advisory whole-file locks between processes | [File locks](standard-library/filelock.md) |
| `signal` | OS signals as pollable counters, clean shutdown | [Signals](standard-library/signal.md) |
| `mmap` | Memory-mapped files, bounds-checked byte access (POSIX) | [Memory-mapped files](standard-library/mmap.md) |
| `net` | TCP, UDP, HTTP and TLS | [Networking](standard-library/networking.md) |
| `crypt` | Hashing, encryption, signatures and encodings | [Cryptography](standard-library/cryptography.md) |
| `task` | OS-thread concurrency and Echoes | *Concurrency* |
| `gfx` | Windows, drawing and Vulkan | *Graphics* |

## One error model everywhere

The library follows three rules, and knowing them lets you guess an
API before you look it up:

1. **Absence is `Option`.** A lookup that may find nothing — an
   environment variable, a JSON field, the mean of an empty list —
   returns `Option<T>`, never a sentinel such as `0`, `""` or `-1`
   standing in for "no answer".
2. **Failure is `Result`.** Parsing, file access and networking return
   `Result<T, E>`, where the error carries enough detail to act on:
   `IoError` has a `kind` and a `message`, `JsonError` has a byte
   `position` and a `message`, and the text parsers return a `str`
   naming the problem.
3. **State is explicit.** A random generator is a value you create and
   pass (`rng_new(42)`), a compiled regular expression is a value you
   reuse, and a socket is a value you close. Nothing important hides
   in module-level state, so the same program behaves the same way on
   every backend.

Values follow the language's ownership rules (*Understanding
Ownership*): helpers that only read take `ref`, helpers that update in
place take `mut_ref`, and most transformations return a fresh value
and leave the original untouched.

## Reading this chapter

Each section below introduces one module, walks through a complete
verified program, and closes with a reference table of the public
pulses grouped by purpose. The examples are the same programs the
book's test script compiles and runs against the current compiler, so
what you read is what the compiler does.
