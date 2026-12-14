# Regular expressions

The `regex` module is a Thompson NFA engine — a Pike VM simulation
written in XPhage itself, so it runs identically on every backend.
Matching is linear-time in the text length: there is no catastrophic
backtracking, and a pattern like `(a+)+$` against a long run of
`a`s finishes immediately. That makes the module safe to point at
text you do not control.

## Compiling and matching

Compile a pattern once with `regex_compile`, or with
`regex_compile_flags` when you want flags: `i` for case-insensitive,
`m` for multi-line anchors and `s` to let `.` match newlines. A
compiled `Regex` is a value you reuse across as many texts as you
like. Compilation returns `Result<Regex, str>`; a malformed pattern
is an error naming the problem and its byte position in the pattern.

```xphage
{{#include ../../examples/37-regex.xp}}
```

```text
nahid@aeoncorex.com user=nahid host=aeoncorex
b/a d/c
found 2 first 12 second 345
```

`regex_find` returns the first match as an `Option<RegexMatch>`,
`regex_find_from` starts the search at a byte offset, and
`regex_find_all` collects every non-overlapping match.
`regex_is_match` asks the boolean question, `regex_full_match`
requires the pattern to cover the whole text, and the one-shot forms
`regex_is_match_pattern` and `regex_find_pattern` compile and search
in a single call for patterns used once.

A `RegexMatch` forge carries the matched `text`, its `start` and
`end` byte offsets, the capture `groups` as text, and their
`group_starts`/`group_ends` offsets. Matches are leftmost-first; a
group that did not participate has start and end `-1`, and
`regex_group` reads a group as an `Option<str>`.

## Replacing and splitting

`regex_replace_all` replaces every match, expanding `$0` to `$9` for
the whole match and its groups and `$$` for a literal dollar sign.
`regex_split` cuts a text at every match. `regex_escape` quotes a
literal string so it can be embedded in a pattern safely — the right
move whenever part of a pattern comes from user input.

```xphage
{{#include ../../examples/46-regex-more.xp}}
```

```text
case-insensitive match? true
split into 3: ada grace alan
escaped: a\+b\.c
year-like number? true
bad pattern: regex: missing closing ')' at pattern byte 9
match 10-20 at 6..11 groups 10 20
```

## Pattern syntax

The syntax is the familiar one:

| Construct | Meaning |
|---|---|
| `abc` | literal text |
| `.` | any Unicode codepoint except newline (with `s`, newline too) |
| `^` `$` | start and end of text (of line, with `m`) |
| `[a-z]` `[^0-9]` | character class, ranges and negation |
| `[:alpha:]` | POSIX class inside a class |
| `\d` `\w` `\s` | Unicode digit (Nd), word (L/M/N/Pc + `_`) and whitespace classes; `\D` `\W` `\S` are their complements |
| `\uXXXX` `\u{XXXXXX}` `\xHH` | codepoint escapes (`\xHH` is U+00HH) |
| `\b` `\B` | word-boundary assertions |
| `(...)` | capturing group |
| `(?:...)` | non-capturing group |
| `a\|b` | alternation |
| `*` `+` `?` | zero or more, one or more, optional |
| `{m,n}` | between *m* and *n* repetitions |
| `*?` `+?` `??` `{m,n}?` | the lazy forms of the quantifiers |

Matching is over Unicode codepoints in UTF-8 text: classes and ranges
see whole characters (`[é-ü]` works), while match offsets stay byte
offsets so they compose with `str_slice`. POSIX classes stay ASCII.
Case-insensitive matching folds simple swap-case for ASCII, Latin-1,
Greek, and Cyrillic.

Backreferences and lookahead are rejected at compile time, by name —
they are the constructs that would break the linear-time guarantee,
so the engine refuses them clearly instead of accepting them slowly.

## Reference

| Group | Pulses |
|---|---|
| Compile | `regex_compile`, `regex_compile_flags`, `regex_escape` |
| Match | `regex_find`, `regex_find_from`, `regex_find_all`, `regex_is_match`, `regex_full_match`, `regex_is_match_pattern`, `regex_find_pattern`, `regex_group` |
| Transform | `regex_replace_all`, `regex_split` |
