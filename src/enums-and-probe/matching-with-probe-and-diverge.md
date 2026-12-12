# Matching with `probe` and `diverge`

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
