# Regular expressions

The `regex` module is a Thompson NFA engine — a Pike VM simulation
written in XPhage itself, so it runs identically on every backend.
Matching is linear-time in the text length: there is no catastrophic
backtracking, and a pattern like `(a+)+$` against a long run of
`a`s finishes immediately.

Compile a pattern once with `regex_compile` (or
`regex_compile_flags` with `i`, `m`, `s`), then search, replace and
split with the compiled value:

```xphage
{{#include ../../examples/37-regex.xp}}
```

```text
nahid@aeoncorex.com user=nahid host=aeoncorex
b/a d/c
found 2 first 12 second 345
```

The syntax is the familiar one: literals, `.`, `^`/`$`, character
classes with ranges, negation and POSIX classes (`[:alpha:]`),
`\d`/`\w`/`\s` and their complements, capturing groups,
`(?:...)` non-capturing groups, alternation, and greedy or lazy
`*`, `+`, `?` and `{m,n}` quantifiers. Matches are
leftmost-first, capture groups report their byte offsets (a group
that did not participate has start and end `-1`), and
`regex_replace_all` expands `$0` to `$9` and `$$` in the
replacement. A malformed pattern is a `Result` error naming the
problem and its byte position in the pattern; backreferences and
lookahead are rejected the same way, by name.
