# Pipelines and f-strings

Two pieces of syntax appear in almost every XPhage program: the pipeline
operator `|>` and the interpolated string `f"..."`.

```xphage
{{#include ../../examples/59-pipeline-and-fstrings.xp}}
```

```text
NAHID
Hello, NAHID! Length: 5
2 + 3 = 5, bigger: true
42
```

## The pipeline operator

`x |> f` passes `x` as the first argument to `f`, and pipelines chain
left to right:

```xphage
atom cleaned = name |> str_trim |> shout
```

This is `shout(str_trim(name))`, written in the order the work happens
instead of inside-out. Any pulse can sit in a pipeline — a standard
library helper, your own pulse, or a closure, as the last line of the
example shows with `41 |> |x: int| x + 1`. Reach for a pipeline when a
value flows through a sequence of transformations; it keeps each step
named and the data moving in one direction.

## F-strings

An f-string interpolates any expression inside `{ }` — a variable, an
arithmetic expression, a comparison, a method call:

```xphage
beam f"Hello, {cleaned}! Length: {str_len(cleaned)}"
beam f"2 + 3 = {2 + 3}, bigger: {10 > 3}"
```

The expression is evaluated and formatted where it stands, so the text
you read is the text that prints, with the values in place. F-strings
are the house style for building messages; string concatenation with
`+` remains available for joining pieces you already hold as values.
