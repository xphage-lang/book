# Memory-mapped files: patching bytes in place

The `io` module reads and writes whole files, copying the content
through a `str`. That is the right shape for configs and source
files, and the wrong shape for a large binary file a program touches
in pieces — a package index, a build cache, an object file, a
database page store. Copying the whole file to read twelve bytes at
offset 40 MB, or rewriting the whole file to patch twelve bytes, is
waste a self-hosted compiler and package manager cannot afford.

The `mmap` module maps the file into memory instead. The operating
system pages it in on demand, and stores land in the file directly.
No raw pointer ever reaches your program: a mapping is a handle, and
every access is bounds-checked against the length fixed when the
file was mapped.

```xphage
{{#include ../../examples/71-mmap.xp}}
```

```text
mapped length: 16
writable: true
wrote slice: 6 bytes
patched byte 6 to '!'
byte 0: 88
byte 16 refused: invalid_input
flushed to file
read back: XPhage!
read-only store refused: permission_denied
file cleaned up: true
```

## Opening a mapping

There are three ways in. `mmap_open_read(path)` maps an existing
file read-only at its current size. `mmap_open_read_write(path)` maps
it read-write, so stores go to the file. `mmap_create(path, len)`
creates or truncates the file to exactly `len` bytes — zero-filled
past the old end — and maps it read-write; that is the "new output
file of known size" shape, and it is destructive to an existing file
at `path`, exactly like `io_write` truncating. `len` must be greater
than zero.

An empty file cannot be mapped, and neither can a directory or
another non-regular file: opening one is `Err(invalid_input)` naming
the fix. A missing file is `Err(not_found)`. At most 64 mappings can
be held at once per process; the 65th open is `Err(other)` naming the
limit. `mmap_len(m)` reports the mapped length, `mmap_path(m)` and
`mmap_mode(m)` what was opened, and `mmap_is_writable(m)` whether
stores are allowed. The length never changes under you from this
module — there is no resize. To grow a file, close the mapping,
extend the file, and map it again.

## Bytes and slices

`mmap_get(m, i)` returns the byte at `i` (0–255) and
`mmap_set(m, i, byte)` stores one. This is the zero-copy path: no
allocation, the page is faulted in by the operating system. Out of
bounds is `Err(invalid_input)` — never a panic and never a wild read
— and a byte outside 0–255 is refused the same way. Storing into a
read-only mapping is `Err(permission_denied)`, checked before any
byte moves.

When a `str` is what the caller wants,
`mmap_read_slice(m, start, count)` copies a window out and
`mmap_write_slice(m, start, data)` copies one in, returning the
bytes written. Slices are binary-safe — embedded NULs are kept — and
all-or-nothing: a window that does not fit whole is an error, never
a partial copy. Reading zero bytes at any start within the mapping
is `Ok("")`.

## Flush and close

The mapping is shared: stores are equivalent to writing the file and
are visible to other processes mapping or reading it, though the
file on disk may not be updated until a flush. `mmap_flush(m)` waits
until modified pages are written to the file; on a read-only mapping
it succeeds at once. `mmap_close(m)` unmaps and closes, exactly
once — a second close, or a forged handle, panics by name, like
filelock and process handles. Read-write mappings are synced before
unmapping, so a plain close does not lose stores; call `mmap_flush`
before closing when the sync error itself matters. Dropping an
`Mmap` without closing holds the mapping until the process exits,
and whether stores reached the file is then up to the operating
system. Flush and close are the contract, not exit.

There is deliberately no private, copy-on-write mode: a private copy
of a file is just `io_read_bytes` with extra steps. Coherence is the
operating system's — bytes another process writes are seen by
`mmap_get`, with no snapshot and no locking here. Multi-byte updates
are not atomic against other tasks or processes either. Ordering
between processes is the `filelock` module's job.

## The one sharp edge: truncation

Truncation by somebody else is inherent to memory mapping itself.
This module never maps beyond the file's size at open time, but if
another process truncates the file smaller while it is mapped,
touching a page past the new end raises `SIGBUS` and kills the
program — no `Result` can catch that. Do not truncate a file that
may be mapped. When writers must be excluded, hold a `filelock` on
the file for the mapping's whole lifetime, so the truncation cannot
happen underneath you. Extending a mapped file is safe; the mapping
simply keeps its fixed length.

On POSIX — Linux, macOS, the BSDs, Android — all of this works.
Windows maps files through a different model this module does not
implement yet, and WASI has no memory mapping in the sandbox: on
both, every open is `Err(other)` naming the platform, never a fake
in-memory copy pretending to be a mapping. Use `io_read_bytes` and
`io_write_bytes` there.

## Reference

| Group | Pulses |
|---|---|
| Opening | `mmap_open_read`, `mmap_open_read_write`, `mmap_create` |
| Inspecting | `mmap_len`, `mmap_path`, `mmap_mode`, `mmap_is_writable` |
| Bytes | `mmap_get`, `mmap_set` |
| Slices | `mmap_read_slice`, `mmap_write_slice` |
| Finishing | `mmap_flush`, `mmap_close` |
| Constants | `MMAP_READ`, `MMAP_READ_WRITE` |
