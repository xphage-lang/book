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

Closures are values (Chapter 18), so the higher-order helpers are
ordinary pulses: `vec_map`, `vec_filter`, `vec_fold`, `vec_sort_by`,
`vec_partition`, `vec_zip` and friends in `collections`, and
`option_map`/`option_and_then`/`result_map`/`result_and_then` in
`core`. When a closure changes the element type, annotate its return
type and give the binding a type:

```xphage
atom labels: Vec<str> = vec_map(scores, |x: int| -> str { return f"{x} pts" })
```

## CSV and text encoding

The `csv` module reads and writes RFC 4180 data — quoted fields,
embedded commas and newlines, doubled quotes — returning
`Result<Vec<Vec<str>>, str>`, with header records as
`Vec<Map<str, str>>` from `csv_parse_records`. The `string` module
also percent-encodes and decodes URL components
(`str_url_encode`/`str_url_decode`), parses and formats integers in
bases 2–36, and measures edit distance with `str_levenshtein`:

```xphage
{{#include ../examples/34-stdlib-more.xp}}
```

```text
doubled first 190 passing 2 total 275
csv rows 3 winner aeon
hello%20world%21
hello world!
```

Small helpers round out the other modules: `json_at_path` navigates
a document by a dotted path (`"users.0.name"`) and `json_merge`
merges two objects; `os_weekday_name` and `os_format_duration_ms`
format time for people; `path_with_extension` and
`io_write_lines`/`io_append_line` cover common file chores;
`float_is_nan`/`float_is_finite`, `hypot` and `math_isqrt` fill in
`math`.

## Networking

The `net` module provides TCP and UDP sockets, an HTTP client and
server, and TLS/HTTPS with verification on by default. Payloads
are binary-safe — embedded NUL bytes round-trip whole — and the
module also parses and fetches URLs (`url_parse`, `http_get_url`,
`https_get_url`), follows redirects (`http_request_follow`), and
serves connections concurrently, one OS task per exchange
(`http_server_serve_concurrent`, Chapter 19):

```xphage
{{#include ../examples/17-net-http.xp}}
```

A full TCP loopback exchange is ordinary `Result`-returning code:

```xphage
{{#include ../examples/18-net-tcp-loopback.xp}}
```

## Cryptography

The `crypt` module hashes, encrypts and signs — SHA-256/512,
HMAC-SHA256, AES-256-GCM, RSA, Ed25519 and X25519, secure
random, UUIDs and hex/base64/base32 encoding — written in
XPhage over OpenSSL, loaded at runtime:

```xphage
{{#include ../examples/30-crypt.xp}}
```

```text
ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad
aGVsbG8=
hello
secret message
true
false
```

Binary values (digests, keys, ciphertext, signatures) are hex
strings. A fresh random IV per AES message is yours to generate
(`aes_generate_iv`), as is key custody; `aes_decrypt` returns
`""` when authentication fails, and the `*_verify` pulses return
`false` for an invalid signature. If OpenSSL 3 or 4 is not
installed, the module panics loudly naming what to install
rather than answering with a stub. SHA-1/MD5 are present for
interoperability only — not for security.

## Core

The `core` module provides `Option`, `Result`, ordering helpers,
`Default`/`Clone`/`Display`/`Debug` nexuses, checked numeric helpers
and `fmt_*` formatting — the vocabulary the rest of the library speaks.

Two more modules have chapters of their own: `task` (OS-thread
concurrency — Chapter 19) and `gfx` (windows, drawing and Vulkan
enumeration/compute — Chapter 20).
