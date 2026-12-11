# Generic Types

Chapter 9 quietly relied on generics: `Vec<int>` and `Vec<str>` are
the same collection specialised for different element types. Generics
let you write that kind of code yourself — one pulse, forge or enum
that works for many types, with the compiler checking each use.

## Generic pulses

A generic pulse declares a type parameter in angle brackets after its
name. Inside the body, that parameter behaves like any other type:
parameters can have it, and the pulse can return it.

`identity<T>` is the smallest possible example — it takes a `T` and
returns the same `T`, whatever `T` turns out to be. `first_or<T>` is
more useful: it borrows a `Vec<T>` with `ref` (Chapter 4), returns
the first element when there is one, and otherwise returns a fallback
of the same type.

At the call site you write nothing special. The type parameter is
inferred from the argument, so `identity(42)` works on `int` and
`identity("xphage")` works on `str`, and `first_or` accepts a
`Vec<str>` with a `str` fallback. Inference keeps call sites as clean
as ordinary pulses while the signature stays fully checked: passing a
fallback of the wrong type is a compile error, not a runtime surprise.

```xphage
{{#include ../examples/20-generics.xp}}
```

```text
identity int: 42
identity str: xphage
empty vec: nobody
first: Ada
```

The empty-vector line is the interesting one. `first_or` checks
`xs.len() > 0` before calling `get(0)`, so the fallback covers the
empty case — the same absence problem `Option` solves in Chapter 10,
answered here with a caller-supplied default.

## Where generics appear

Generic pulses are only the beginning:

- **Generic forges and enums** are first-class too, so your own data
  types can be parameterised the way `Vec<T>`, `Option<T>` and
  `Result<T, E>` are.
- **Nexus bounds** restrict a type parameter to types that provide
  certain behaviour. Chapter 6 introduced the shape with `<T: Animal>`:
  inside such a pulse you may call the nexus's methods on a `T`,
  because the bound guarantees every concrete type supplies them.

## Why generics cost nothing at runtime

A generic pulse is specialised for the concrete types it is used
with, so there is no boxing, no dynamic dispatch and no runtime type
checking to pay for. `identity(42)` compiles to code that moves an
`int`; `identity("xphage")` compiles to code that moves a `str`. You
get abstraction at the source level and direct, native code in the
binary — the performance promise from the Introduction, applied to
your own abstractions.

Reach for a generic when the logic is identical and only the type
changes. If the logic differs per type, that is what nexuses are for;
generics plus bounds combine the two.
