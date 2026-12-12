# Defining an enum

```xphage
{{#include ../../examples/08-enum-probe.xp}}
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

Compare this with a forge from *Using Forges to Structure Data*. A forge is an *and* type — a user
has a name *and* a score *and* an admin flag, all at once. An enum is an
*or* type — a shape is exactly one variant at a time. Choosing between
them is mostly a matter of asking which sentence describes your data.
