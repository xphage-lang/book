# JSON

The `json` module parses, builds, navigates and prints JSON
documents. A document is a `Json` value — an enum with `Null`,
`Bool`, `Number`, `String`, `Array` and `Object` variants — so a
document is ordinary XPhage data you can store in a `Vec`, pass to a
pulse and compare with `json_equal`. *Project: A Score Tracker* met
the basics; this section covers the whole module.

## Parsing

`json_parse` returns `Result<Json, JsonError>`. The error carries the
byte `position` where parsing failed and a `message` saying why, so a
program can point at the exact character that broke the document.

```xphage
{{#include ../../examples/16-json.xp}}
```

## Reading a document

Accessors return `Option`, because the field you ask for may not be
there — or may hold a different kind of value than you expected.
`json_get` reads an object field, `json_at` an array element,
`json_len` the size of an array or object, `json_keys` an object's
keys and `json_has` tests for a field. The `json_as_bool`,
`json_as_number` and `json_as_string` pulses unwrap a scalar when the
kind matches. `json_kind` names a value's kind as text, and the
`json_is_null` … `json_is_object` predicates test it directly.

For nested documents, `json_at_path` walks a dotted path in one call:
`json_at_path(doc, "users.0.name")` follows object fields and array
indexes together and returns `None` the moment a step is missing.

## Building a document

Construction mirrors reading. `json_null`, `json_bool`, `json_number`
and `json_string` make scalars; `json_array_empty` and
`json_object_empty` start containers; `json_array` and `json_object`
wrap a ready-made `Vec<Json>` or `Map<str, Json>`. `json_push` and
`json_set` return the updated container as an `Option` — `None` when
the value is not the container kind the pulse expects — so building
is a chain of new values, in keeping with the language's value
semantics. `json_merge` combines two objects into one.

```xphage
{{#include ../../examples/28-json-build.xp}}
```

## Printing

`json_stringify` renders compact JSON and `json_stringify_pretty`
renders it indented for people. Both sort object keys, so the same
document always prints the same text — output you can diff, cache and
checksum with confidence.

```xphage
{{#include ../../examples/43-json-more.xp}}
```

```text
kind object, keys 2
first user nahid
has live? true
{"live":true,"users":[{"name":"nahid","score":95}],"version":"0.1.2"}
bad json reported at byte 1
```

## Reference

| Group | Pulses |
|---|---|
| Parse and print | `json_parse`, `json_stringify`, `json_stringify_pretty` |
| Construct | `json_null`, `json_bool`, `json_number`, `json_string`, `json_array_empty`, `json_object_empty`, `json_array`, `json_object`, `json_push`, `json_set`, `json_merge` |
| Navigate | `json_get`, `json_at`, `json_at_path`, `json_len`, `json_keys`, `json_has` |
| Inspect | `json_kind`, `json_is_null`, `json_is_bool`, `json_is_number`, `json_is_string`, `json_is_array`, `json_is_object`, `json_as_bool`, `json_as_number`, `json_as_string`, `json_equal` |
