# CSV and text encoding

The `csv` module reads and writes RFC 4180 data — quoted fields,
embedded commas and newlines, doubled quotes — returning
`Result<Vec<Vec<str>>, str>`, with header records as
`Vec<Map<str, str>>` from `csv_parse_records`. The `string` module
also percent-encodes and decodes URL components
(`str_url_encode`/`str_url_decode`), parses and formats integers in
bases 2–36, and measures edit distance with `str_levenshtein`:

```xphage
{{#include ../../examples/34-stdlib-more.xp}}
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
