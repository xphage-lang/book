# Operators

XPhage's operators will look familiar from C, Rust or JavaScript, with
the same precedence rules:

```xphage
{{#include ../../examples/60-operators.xp}}
```

```text
17 + 5 = 22
17 - 5 = 12
17 * 5 = 85
17 / 5 = 3
17 % 5 = 2
17 > 5 is true, 17 == 5 is false, 17 != 5 is true
sunny && warm = false
sunny || warm = true
!warm = true
count = 6
precedence: 14 vs 20
```

## Arithmetic

`+`, `-`, `*`, `/` and `%` (remainder) work on numbers. Dividing two
`int`s gives an `int` — `17 / 5` is `3`, the fraction discarded — while
dividing two `float`s keeps the fraction. `+` also joins strings:
`"Hello, " + name`. There is no silent mixing of types: to combine an
`int` with a `float`, convert explicitly with `cast`, so every
conversion is visible in the source.

## Comparison and logic

`==` and `!=` test equality, `<`, `<=`, `>` and `>=` order values, and
every comparison produces a `bool`. Logic operators combine bools:
`&&` (and), `||` (or) and `!` (not). Conditions in `if` and `while`
must be `bool` — numbers and strings are never treated as truthy.

## Compound assignment

`+=`, `-=`, `*=` and `/=` update a `shadow` in place: `count += 5` is
`count = count + 5`, written once instead of twice.

## Precedence

Multiplication and division bind tighter than addition and subtraction,
so `2 + 3 * 4` is `14`. Parentheses override precedence —
`(2 + 3) * 4` is `20` — and when an expression needs a second look to
parse, parentheses are cheaper than the reader's time.

Two operators get chapters of their own later: `|>` passes a value
through pulses (*Pipelines and f-strings*), and `?` propagates
`Option`/`Result` failure (*Error Handling*).
