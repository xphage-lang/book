# Strings

The `string` module is a set of `str_*` free functions over XPhage's
`str` type, plus `char_*` helpers for single characters. Strings are
values: every transformation returns a new string and leaves the
original alone, which makes the `|>` pipeline a natural way to chain
them — `"  hello  " |> str_trim |> str_upper` is `"HELLO"`.

```xphage
{{#include ../../examples/12-string.xp}}
```

## Searching and slicing

Search pulses answer in byte offsets. `str_find` returns the offset of
the first match (or `-1`), `str_find_last` the last, and
`str_find_from` starts the search at a given offset; `str_contains`,
`str_starts_with` and `str_ends_with` are the boolean forms, and
`str_count` counts non-overlapping occurrences. Slicing mirrors them:
`str_slice(s, start, end)`, `str_slice_from`, `str_slice_to`,
`str_left` and `str_right`. Two pulses return `Option` because the
answer may not exist: `str_split_once` splits at the first separator
into a `(str, str)` pair, and `str_strip_prefix`/`str_strip_suffix`
hand back the remainder only when the affix is really there.

```xphage
{{#include ../../examples/39-string-more.xp}}
```

```text
find fox at 16, count o: 2
starts/ends: true true
slice: [quick] left: [the]
key name value nahid
version 0.1.3
pad: [00042] [--hi--]
title: Hello Xphage World
ff in hex is 255, back: ff
edit distance kitten/sitting: 3
words: 4, blank? true
```

## Case, padding and shape

`str_upper`, `str_lower`, `str_title` and `str_capitalize` change
case; `str_trim`, `str_trim_left`, `str_trim_right` and
`str_trim_chars` remove surrounding characters; `str_pad_left`,
`str_pad_right` and `str_center` pad to a width with a chosen
character — the building blocks of aligned tables and zero-padded
numbers. `str_repeat` and `str_reverse` do what their names say, and
the predicates `str_is_empty`, `str_is_blank`, `str_is_ascii`,
`str_is_alpha`, `str_is_digit`, `str_is_alnum`, `str_is_upper`,
`str_is_lower` and `str_is_utf8` classify a whole string at once.
`str_len` counts bytes; `str_char_count` counts characters.

## Splitting, joining and replacing

`str_split` cuts on a delimiter, `str_split_lines` and
`str_split_words` cut on lines and whitespace, and `str_join` puts a
`Vec<str>` back together with a separator. `str_replace` replaces
every occurrence, `str_replace_first` only the first, and `str_remove`
deletes a substring. `str_common_prefix` finds the shared beginning
of two strings — handy for path and completion logic.

## Parsing and formatting

Parsing is fallible, so it returns `Result`:

```xphage
{{#include ../../examples/25-string-parse.xp}}
```

`str_parse_int`, `str_parse_float` and `str_parse_bool` read the
obvious forms; `str_parse_int_radix` and `int_to_str_radix` work in
any base from 2 to 36. In the other direction, `int_to_str`,
`bool_to_str`, `float_to_str`, `float_to_str_prec`,
`str_format_float`, `str_format_int`, `str_format_hex` and
`str_format_bin` render values as text. The total counterparts
`str_to_int`, `str_to_float` and `str_to_bool` always answer, for
input you have already validated.

## Encoding

`str_url_encode` percent-encodes a URL component and
`str_url_decode` reverses it as a `Result`, so a malformed `%`
sequence is reported rather than guessed at. `str_to_hex` and
`hex_to_str` convert between text and hexadecimal. Finally,
`str_levenshtein` measures edit distance — the same measure behind
"did you mean …?" suggestions.

## Building a string piece by piece

Repeated `out = out + piece` copies the whole prefix on every step,
so assembling a large string that way is quadratic. `StringBuilder`
is the canonical incremental form: `sb_new` starts one,
`sb_push`/`sb_push_char`/`sb_push_int`/`sb_push_bool`/`sb_push_line`
append pieces, `sb_len` and `sb_is_empty` report progress,
`sb_clear` resets it for reuse, and `sb_build` joins everything in
one pass — linear in the output size. Building does not consume the
builder, so you can snapshot, push more, and build again.
`str_join` remains the one-shot form for a `Vec<str>` already in hand.

```xphage
{{#include ../../examples/66-stdlib-mature.xp}}
```

```text
word counts
the: 2
cat: 1

exit 0, output [captured]
```

## Reference

| Group | Pulses |
|---|---|
| Measure | `str_len`, `str_length`, `str_char_count`, `str_is_empty`, `str_is_blank` |
| Search | `str_find`, `str_find_from`, `str_find_last`, `str_contains`, `str_starts_with`, `str_ends_with`, `str_count`, `str_common_prefix` |
| Slice | `str_slice`, `str_slice_from`, `str_slice_to`, `str_left`, `str_right`, `str_char_at`, `str_split_once`, `str_rsplit_once`, `str_strip_prefix`, `str_strip_suffix` |
| Transform | `str_upper`, `str_lower`, `str_title`, `str_capitalize`, `str_trim`, `str_trim_left`, `str_trim_right`, `str_trim_chars`, `str_reverse`, `str_repeat`, `str_pad_left`, `str_pad_right`, `str_center` |
| Split and join | `str_split`, `str_split_lines`, `str_split_words`, `str_join`, `str_replace`, `str_replace_first`, `str_remove` |
| Classify | `str_is_ascii`, `str_is_alpha`, `str_is_digit`, `str_is_alnum`, `str_is_upper`, `str_is_lower`, `str_is_utf8` |
| Parse and format | `str_parse_int`, `str_parse_float`, `str_parse_bool`, `str_parse_int_radix`, `int_to_str_radix`, `int_to_str`, `bool_to_str`, `float_to_str`, `float_to_str_prec`, `str_format_float`, `str_format_int`, `str_format_hex`, `str_format_bin`, `str_to_int`, `str_to_float`, `str_to_bool` |
| Encode | `str_url_encode`, `str_url_decode`, `str_to_hex`, `hex_to_str`, `str_levenshtein` |
| Builder | `StringBuilder`, `sb_new`, `sb_push`, `sb_push_char`, `sb_push_int`, `sb_push_bool`, `sb_push_line`, `sb_len`, `sb_is_empty`, `sb_clear`, `sb_build` |
| Characters | `char_is_digit`, `char_is_alpha`, `char_is_alnum`, `char_is_lower`, `char_is_upper`, `char_is_space`, `char_is_hexdigit`, `char_to_upper`, `char_to_lower`, `char_to_digit`, `char_to_str`, `str_from_byte` |
