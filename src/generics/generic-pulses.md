# Generic pulses

A generic pulse declares a type parameter in angle brackets after its
name. Inside the body, that parameter behaves like any other type:
parameters can have it, and the pulse can return it.

`identity<T>` is the smallest possible example — it takes a `T` and
returns the same `T`, whatever `T` turns out to be. `first_or<T>` is
more useful: it borrows a `Vec<T>` with `ref` (*Understanding Ownership*), returns
the first element when there is one, and otherwise returns a fallback
of the same type.

At the call site you write nothing special. The type parameter is
inferred from the argument, so `identity(42)` works on `int` and
`identity("xphage")` works on `str`, and `first_or` accepts a
`Vec<str>` with a `str` fallback. Inference keeps call sites as clean
as ordinary pulses while the signature stays fully checked: passing a
fallback of the wrong type is a compile error, not a runtime surprise.

A closure argument can fix a type parameter too. When a generic pulse
takes a `pulse(Box<T>) -> T`, passing `|bx: Box<int>| bx.value + 1`
infers `T = int` from the annotated parameter — nested generics
included — and when it takes a `pulse(T) -> U`, the closure body's
return type can infer `U`, so mapping a `Vec<int>` with
`|x| f"n={x}"` produces a `Vec<str>` with no annotation anywhere.
The annotation still has to fit: a parameter whose type has the
wrong shape for the expected type, or a later argument that
disagrees with the type already inferred, is a compile error.

The same holds for a method's own type parameters. A generic method
such as `pulse map<U>(self, f: pulse(T) -> U) -> U` inside
`impl<T> Box<T>` infers `U` from the closure argument — its annotated
parameter type or its body's return type — or from a later argument,
so `b.map(|x| f"n={x}")` on a `Box<int>` produces a `str` with no
annotation anywhere. The receiver fixes the impl's parameters first;
each distinct method instantiation is then specialized for that call.

```xphage
{{#include ../../examples/20-generics.xp}}
```

```text
identity int: 42
identity str: xphage
empty vec: nobody
first: Ada
```

The empty-vector line is the interesting one. `first_or` checks
`xs.len() > 0` before calling `get(0)`, so the fallback covers the
empty case — the same absence problem `Option` solves in *Error Handling*,
answered here with a caller-supplied default.
