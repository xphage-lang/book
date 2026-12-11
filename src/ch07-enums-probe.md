# Enums and Pattern Matching

An enum is a type whose value is one of a fixed set of variants — and in
XPhage, variants can carry payloads. That combination is more powerful
than it first sounds: it lets a type say "a shape is a circle with a
radius, *or* a rectangle with a width and height, *or* a dot with nothing
at all", and pattern matching with `probe` lets you handle each case with
its payload in hand.

## Defining an enum

```xphage
{{#include ../examples/08-enum-probe.xp}}
```

```text
circle area ~ 12
rect area = 12
dot area = 0
a circle of radius 5
```

The definition lists the variants. `Circle(int)` carries one `int`,
`Rect(int, int)` carries two, and `Dot` carries nothing. Values are built
by naming the variant through the type: `Shape.Circle(2)`,
`Shape.Rect(3, 4)`, `Shape.Dot`.

Compare this with a forge from Chapter 5. A forge is an *and* type — a user
has a name *and* a score *and* an admin flag, all at once. An enum is an
*or* type — a shape is exactly one variant at a time. Choosing between
them is mostly a matter of asking which sentence describes your data.

## Matching with `probe` and `diverge`

To use an enum value, `probe` it. Each `diverge` arm names a variant and
binds its payload to names you choose:

```xphage
pulse area(s: Shape) -> int {
    probe s {
        diverge Shape.Circle(r) -> { return 3 * r * r }
        diverge Shape.Rect(w, h) -> { return w * h }
        diverge Shape.Dot -> { return 0 }
    }
    return 0
}
```

In the `Circle` arm, `r` is the radius the value was built with; in the
`Rect` arm, `w` and `h` are the width and height. The payload is only in
scope inside its own arm, which is exactly right — there is no radius to
talk about for a dot.

Write an arm for every variant. That discipline is the point of the
construct: when you later add a variant to the enum, every `probe` over it
is a place that must consciously decide what the new case means, rather
than silently falling through some default.

Arms come in two forms, both shown in the example. A block arm,
`diverge Shape.Circle(r) -> { return 3 * r * r }`, holds statements in
braces. A single-statement arm, as in the second `probe` in `main`, needs
no braces:

```xphage
probe Shape.Circle(5) {
    diverge Shape.Circle(r) -> beam f"a circle of radius {r}"
    diverge Shape.Rect(w, h) -> beam f"a {w}x{h} rectangle"
    diverge Shape.Dot -> beam "just a dot"
}
```

Use whichever form the arm's work calls for; keep the style consistent
within one `probe` where you can.

## The enums you already know: `Option` and `Result`

You met the two most important enums in Chapter 2. `Option<T>` is `Some`
with a payload or `None` without; `Result<T, E>` is `Ok` with a value or
`Err` with an error. They come from the `core` module, and everything you
have just learned applies to them:

```xphage
{{#include ../examples/09-option-result.xp}}
```

```text
found Ada
user 9 or guest: guest
ok: 5
error: division by zero
ok: 4
error: division by zero
```

`find_user` returns `Option<str>` — `Option.Some("Ada")` for a known id,
`Option.None` otherwise — and the caller probes it. `divide` returns
`Result<int, str>`, carrying either the quotient or the reason it cannot
produce one. `show_result` probes a `Result` in one place so every caller
reports success and failure the same way.

Two helpers deserve a mention. `option_unwrap_or(value, fallback)` gives
you the payload of a `Some`, or the fallback for `None` — handy when a
sensible default exists, as with `"guest"`. And the `?` operator, seen in
`divide_twice`, propagates failure to the caller: `divide(a, b)?` yields
the `Ok` payload, or returns the `Err` from `divide_twice` immediately.
Chapter 10 is devoted to error handling; the seed of it is here, and it is
just enums all the way down.

## Summary

Enums model *or* data, variants carry payloads, and `probe`/`diverge`
handles each variant with its payload bound. `Option` and `Result` are
enums from `core`, which is why absence and failure in XPhage are values
you handle explicitly rather than surprises. Next, we zoom out from single
values to whole programs: packages, modules and the tri-modular
architecture.
