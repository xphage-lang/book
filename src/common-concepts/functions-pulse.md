# Functions: `pulse`

Functions are declared with `pulse`. Parameters carry types, `->` gives the return type, and `return` hands a value back to the caller. A pulse with no `->` returns nothing.

```xphage
{{#include ../../examples/03-pulse-functions.xp}}
```

```text
Hello, Ada!
factorial(5) = 120
add(20, 22) = 42
```

`greet` shows the common shape: take a `str`, return a `str` built with an f-string. `factorial` shows recursion — a pulse may call itself, and the base case (`if n <= 1`) stops the descent. `add` shows that a short pulse can live on one line.

`pulse main() -> int` sets the process exit code, exactly as in C: returning `0` signals success to the shell, and any other value can signal failure. A `main` with no return type simply exits with code 0.

## Parameters, early return and no return

Every parameter is typed, and parameters are values: a pulse receives
its own copy unless the signature says `ref` or `mut_ref` (*Understanding
Ownership*). `return` leaves the pulse immediately, which makes guard
clauses natural — handle the exceptional case first, then write the
main path without nesting:

```xphage
pulse grade(score: int) -> str {
    if score >= 90 { return "A" }
    if score >= 50 { return "pass" }
    return "retry"
}
```

A pulse with no `->` returns nothing and is called for its effect —
printing, writing, sending. A pulse with `-> T` must return a `T` on
every path; the compiler checks, so a missing case is a compile error,
never a surprise at run time.
