# Files and I/O

The `io` module reads and writes files, walks directories, talks to
the console and manipulates paths. Every fallible call returns
`Result<_, IoError>`. An `IoError` is a forge with two fields: `kind`,
a stable numeric category, and `message`, a human-readable
explanation that names the path involved. `io_error_kind_name`
renders a kind as text, so a program can log `not_found` rather than
`1` and branch on the kind rather than on message wording.

```xphage
{{#include ../../examples/14-io-files.xp}}
```

## Reading and writing

`io_read` reads a whole file as text and `io_read_bytes` reads it
byte-for-byte — payloads with embedded NUL bytes round-trip whole.
`io_write` and `io_write_bytes` create or replace a file and report
how many bytes landed; `io_append` adds to the end. For line-oriented
data, `io_read_lines` returns a `Vec<str>`, `io_write_lines` writes
one, and `io_append_line` appends a single line with its newline.
Piped input has its own whole-read form: `io_read_stdin` returns
all of stdin exactly, and `io_read_stdin_lines` returns it as lines
(the stdin counterpart of `io_read_lines`) — the shape a filter or
a compiler reading source from a pipe wants. Reading consumes
stdin, so a second call returns an empty result. `io_copy` and
`io_move` relocate files, `io_delete` removes a file or
an empty directory, and `io_size` reports a file's length.
`io_write_atomic(path, content)` replaces a file atomically: it
writes a sibling temp file and renames it over `path`, so readers
see the old file or the new one, never a torn write; on failure
the temp is removed and the original is untouched. That is atomic
visibility, not crash durability — there is no fsync, and the
fixed temp name means concurrent writers to one path must
serialize.

## Directories and metadata

`io_exists`, `io_is_file` and `io_is_dir` answer questions without
failing. `io_mkdir` creates one directory; `io_mkdir_all` creates the
whole chain and is happy when it already exists, which makes it the
right call before writing into a fresh output tree. `io_list_dir`
returns the entry names in a directory. `io_walk_dir(path)`
lists every entry under a directory recursively as full paths, in
deterministic depth-first order (a directory before its contents,
siblings sorted), so source discovery is reproducible and filters
with `io_is_file`/`path_extension`; any unreadable directory
fails the whole walk rather than returning a partial list, and
nesting past 128 — a symlink cycle, since `io_is_dir` follows
links — is an `invalid_input` error instead of a hang.
`io_remove_all(path)` removes a file or a whole tree
children-before-parents and is idempotent: `Ok(false)` when the
path did not exist. `io_temp_file` creates a
fresh temporary file and returns its path, and `io_temp_dir` names
the system temporary directory.

```xphage
{{#include ../../examples/41-io-paths.xp}}
```

```text
mkdir_all true
wrote 13 bytes
appended 6 bytes
lines 3 last third
entries 1 first notes.txt
basename notes.txt stem notes ext .txt
as markdown: xphage_book_dir/notes.md
is_dir true is_file true
file deleted true
dir deleted true
```

## Paths are strings, handled carefully

Paths stay plain `str` values, and the `path_*` pulses do the
string surgery correctly: `path_join` and `path_join3` combine
segments with the platform separator, `path_basename`,
`path_dirname`, `path_extension` and `path_stem` take a path apart,
`path_with_extension` swaps the extension, `path_normalize` cleans
`.` and `..` segments, `path_is_absolute` classifies, and
`path_absolute` resolves a path against the working directory as a
`Result`.

## The console

The `beam` statement is the one canonical way to print a line to
standard output. The console pulses cover the cases `beam` does
not: `print` writes an exact `str` to standard output with no
trailing newline, `eprint` writes an exact `str` to standard error
(add `"\n"` yourself for a line), and `input(prompt)` shows a
prompt and reads a line from standard input. There is no
`println`/`eprintln` duplicate.

## Error kinds

| Kind | Meaning |
|---|---|
| 1 | not found |
| 2 | permission denied |
| 3 | already exists |
| 4 | is a directory |
| 5 | not a directory |
| 6 | directory not empty |
| 7 | invalid input |
| 8 | other |
| 9–13 | connection refused, timed out, host not found, connection closed, TLS ([Networking](networking.md)) |

The same `IoError` type serves `io`, `os` and `net`, so one error
handler covers files, processes and sockets alike.

## Reference

| Group | Pulses |
|---|---|
| Files | `io_read`, `io_read_bytes`, `io_write`, `io_write_bytes`, `io_append`, `io_read_lines`, `io_write_lines`, `io_append_line`, `io_copy`, `io_move`, `io_delete`, `io_size`, `io_write_atomic` |
| Directories | `io_exists`, `io_is_file`, `io_is_dir`, `io_mkdir`, `io_mkdir_all`, `io_list_dir`, `io_walk_dir`, `io_remove_all`, `io_temp_file`, `io_temp_dir` |
| Console | `print`, `eprint`, `input`, `io_read_stdin`, `io_read_stdin_lines` (line output is the `beam` statement) |
| Paths | `path_join`, `path_join3`, `path_basename`, `path_dirname`, `path_extension`, `path_stem`, `path_with_extension`, `path_normalize`, `path_is_absolute`, `path_absolute` |
| Errors | `io_error`, `io_error_kind_name` |
