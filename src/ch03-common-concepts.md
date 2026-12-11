# Common Programming Concepts

This chapter covers the concepts that appear in almost every program: variables, data types, functions and control flow. If you have programmed before, much of this will feel familiar — the interest is in how XPhage spells it, and in a few deliberate choices about mutability and conversion.

## Variables: `atom` and `shadow`

An `atom` never changes; a `shadow` can. Prefer `atom` — say `shadow` only when you mean mutation. That one keyword makes intent visible at a glance: when you read `shadow`, you know to watch for later assignments.

```xphage
{{#include ../examples/02-variables-and-types.xp}}
```

```text
score=42 ratio=3.14 language=XPhage
ready=true initial=X count=2
int division 7 / 2 = 3, remainder 7 % 2 = 1
float division 7.0 / 2.0 = 3.5
cast(3.9, int) = 3
comparison 42 > 10 is true
```

A few things to notice:

- Type annotations use a colon: `atom score: int = 42`. When the type is obvious from the value, as with `shadow count = 0`, you may leave it out and let the compiler infer it.
- `count += 1` and `count = count + 1` do the same job; the compound form is simply shorter.
- `beam` prints a line, and an f-string such as `f"score={score}"` interpolates any expression inside `{ }` — a variable, an arithmetic expression, even a comparison.
- Semicolons are optional. One statement per line is the house style, and the braces delimiting blocks keep the structure clear.

## Data types

The core types are `int` (64-bit), `float` (64-bit), `bool`, `str` and `char`. A `str` is written with double quotes and a `char` — a single character — with single quotes, as in `'X'`.

Arithmetic follows the types. Dividing two `int`s gives an `int`, discarding the fraction, and `%` gives the remainder: `7 / 2` is `3` and `7 % 2` is `1`. Dividing two `float`s keeps the fraction: `7.0 / 2.0` is `3.5`. Comparisons such as `42 > 10` produce a `bool`.

Conversions are explicit. There is no silent narrowing or widening; `cast(3.9, int)` is how you say "yes, I really want the integer part", and it gives `3`. When you need exact widths — for file formats, protocols or interfacing with other systems — sized numerics such as `i32`, `u64` and `f32` are available, and `sizeof` reports a type's size in bytes:

```xphage
{{#include ../examples/23-sized-numerics.xp}}
```

```text
i32=42 u64=1000000 f32=1.5
sizeof(int)=8 sizeof(i32)=4
char: X
```

Module-level string constants use `global`. They are visible in every pulse in the file, which makes them handy for names and labels your whole program shares:

```xphage
{{#include ../examples/24-constants.xp}}
```

```text
XPhage — From Silicon to the Stars
```

## Functions: `pulse`

Functions are declared with `pulse`. Parameters carry types, `->` gives the return type, and `return` hands a value back to the caller. A pulse with no `->` returns nothing.

```xphage
{{#include ../examples/03-pulse-functions.xp}}
```

```text
Hello, Ada!
factorial(5) = 120
add(20, 22) = 42
```

`greet` shows the common shape: take a `str`, return a `str` built with an f-string. `factorial` shows recursion — a pulse may call itself, and the base case (`if n <= 1`) stops the descent. `add` shows that a short pulse can live on one line.

`pulse main() -> int` sets the process exit code, exactly as in C: returning `0` signals success to the shell, and any other value can signal failure. A `main` with no return type simply exits with code 0.

## Control flow: `if`, `elif` and `else`

```xphage
{{#include ../examples/04-if-elif-else.xp}}
```

```text
95 -> A
85 -> B
75 -> C
40 -> F
sunny but not warm
```

The condition after `if` must be a `bool`; XPhage does not treat numbers or strings as truthy. `elif` chains further conditions, and `else` catches everything left over. Boolean operators are `&&` (and), `||` (or) and `!` (not), as in `sunny && !warm`.

Because each branch of `grade` returns, the first matching condition wins and the rest are never evaluated — a clean way to express a ladder of thresholds.

## Control flow: loops

```xphage
{{#include ../examples/05-loops.xp}}
```

```text
sum 0..5 = 10
odd sum up to 7 = 16
i = 1
i = 2
i = 3
```

`for i in 0..5` iterates over a half-open range: 0, 1, 2, 3, 4 — the start is included, the end is not, so `0..5` has exactly five values and the sum is 10. Half-open ranges match how indexes work, which you will appreciate when looping over collections in Chapter 9.

`while` repeats for as long as its condition holds. Inside a loop, `continue` skips to the next iteration and `break` leaves the loop entirely. The `while` example uses both: even numbers are skipped with `continue`, and once `n` passes 7 the loop breaks, leaving the odd sum 1 + 3 + 5 + 7 = 16.

## Summary

You now have the everyday vocabulary of XPhage: `atom` and `shadow` for bindings, the core and sized types with explicit `cast` conversions, `pulse` for functions, and `if`/`elif`/`else`, `for` and `while` for control flow. The next chapter takes up the question every language must answer: who owns a value, and who may change it?
