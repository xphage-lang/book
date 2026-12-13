# CSV and text encoding

The `csv` module reads and writes RFC 4180 data — the dialect
spreadsheets speak: fields separated by commas, records by newlines,
and a field wrapped in double quotes when it contains a comma, a
quote or a newline, with a literal quote written doubled. Parsing
returns `Result<_, str>`, so malformed input is reported with a
message rather than silently misread.

## Rows and records

`csv_parse` returns `Vec<Vec<str>>`, one inner list per record.
When the first record is a header, `csv_parse_records` does the
bookkeeping for you and returns `Vec<Map<str, str>>`, so fields are
read by column name. `csv_parse_delim` takes a different delimiter
character for the semicolon and tab dialects common in European
exports.

Writing mirrors reading: `csv_stringify` renders rows,
`csv_stringify_delim` renders them with a chosen delimiter,
`csv_stringify_records` renders records under a header, and
`csv_escape_field` quotes a single field exactly when quoting is
needed.

```xphage
{{#include ../../examples/45-csv-more.xp}}
```

```text
records 2
first note: hello, world
second note: said "hi"
name,score
nahid,95

semicolon fields 3
```

The quoted fields above survive the round trip intact: the comma in
`hello, world` does not split the field, and the doubled quotes in
the source become the literal quotes in `said "hi"`.

## Text encoding companions

CSV rarely travels alone, so the neighbouring modules cover the
encodings that surround it. The `string` module percent-encodes and
decodes URL components (`str_url_encode`/`str_url_decode`), converts
between text and hexadecimal (`str_to_hex`/`hex_to_str`), and parses
and formats integers in bases 2–36 ([Strings](strings.md)). The
`crypt` module adds base64, base64url and base32
([Cryptography](cryptography.md)), and `json` handles the other
ubiquitous interchange format ([JSON](json.md)).

```xphage
{{#include ../../examples/34-stdlib-more.xp}}
```

```text
doubled first 190 passing 2 total 275
csv rows 3 winner aeon
hello%20world%21
hello world!
```

## Reference

| Group | Pulses |
|---|---|
| Parse | `csv_parse`, `csv_parse_delim`, `csv_parse_records` |
| Write | `csv_stringify`, `csv_stringify_delim`, `csv_stringify_records`, `csv_escape_field` |
