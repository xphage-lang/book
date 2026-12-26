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
`io_copy` and `io_move` relocate files, `io_delete` removes a file or
an empty directory, and `io_size` reports a file's length.

## Directories and metadata

`io_exists`, `io_is_file` and `io_is_dir` answer questions without
failing. `io_mkdir` creates one directory; `io_mkdir_all` creates the
whole chain and is happy when it already exists, which makes it the
right call before writing into a fresh output tree. `io_list_dir`
returns the entry names in a directory. `io_temp_file` creates a
fresh temporary file and returns its path, and `io_temp_dir` names
the system temporary directory; `io_make_temp_dir` goes one step
further and creates a unique temporary directory for build scratch.
For build-driver questions there is metadata beyond size:
`io_mtime_ms` reports a file's modification time as a `Result`
(the comparison an incremental rebuild makes), `io_is_symlink`
and `io_is_executable` classify without failing, and
`io_canonical_path` resolves a path with symlinks followed — the
identity two different spellings of one module file share — as a
`Result` that errors when the path does not exist. The rest of
the driver surface: `io_permissions` and `io_set_permissions`
read and set POSIX mode bits as one `int` (compose them from
the `IO_PERM_*` constants; an out-of-range mode is
`Err(invalid_input)`, never silently masked),
`io_read_link` returns a symlink's stored target exactly as
written — broken links included — and errors for a non-link,
`io_create_symlink` creates a link (dangling targets allowed),
and `io_set_mtime_ms` stamps a file's modification time, the
write side of the incremental-rebuild comparison. On Windows
permissions honour only the read-only bit, `io_read_link` is
not implemented, symlink creation needs Developer Mode or
elevation, and mtime setting has one-second resolution.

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

For compiler- and driver-style path algebra there is also a
component level: `path_components(p)` splits a path into its
components (`/` first for an absolute path, `.` and empty segments
dropped, `..` kept), `path_join_all(parts)` joins a whole
`Vec<str>` of segments, `path_strip_prefix(p, prefix)` and
`path_relative_to(p, base)` answer `Option<str>` — component-wise,
never by raw string prefix, so stripping `src` from `srcx/a.xp`
does not apply — and `path_with_file_name(p, name)` keeps the
directory and swaps the final component. These are lexical:
the separator is `/` and a backslash is an ordinary character
(only `path_is_absolute` also recognises a Windows drive prefix).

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
| Files | `io_read`, `io_read_bytes`, `io_write`, `io_write_bytes`, `io_append`, `io_read_lines`, `io_write_lines`, `io_append_line`, `io_copy`, `io_move`, `io_delete`, `io_size` |
| Directories | `io_exists`, `io_is_file`, `io_is_dir`, `io_mkdir`, `io_mkdir_all`, `io_list_dir`, `io_temp_file`, `io_temp_dir`, `io_make_temp_dir`, `io_mtime_ms`, `io_set_mtime_ms`, `io_is_symlink`, `io_is_executable`, `io_canonical_path`, `io_permissions`, `io_set_permissions`, `io_read_link`, `io_create_symlink` |
| Console | `print`, `eprint`, `input` (line output is the `beam` statement) |
| Paths | `path_join`, `path_join3`, `path_join_all`, `path_basename`, `path_dirname`, `path_extension`, `path_stem`, `path_with_extension`, `path_with_file_name`, `path_components`, `path_strip_prefix`, `path_relative_to`, `path_normalize`, `path_is_absolute`, `path_absolute` |
| Errors | `io_error`, `io_error_kind_name` |
