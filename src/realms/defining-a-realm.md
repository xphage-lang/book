# Defining a realm

Write `realm`, a name, and a block. Everything declared inside the block
belongs to the realm:

```xphage
{{#include ../../examples/54-realm.xp}}
```

```text
area=12.5664
circumference=12.5664
Nahid is a champion
```

Inside `Geometry`, the pulses refer to `PI` by its short name — members
of a realm see each other directly, with no prefix. From outside, you
walk the path with `::`: `Geometry::circumference(2.0)` names the pulse
by its full address.

## What a realm can hold

A realm is a home for declarations of every kind:

| Declaration | Example inside a realm |
|---|---|
| `const` | `const PI: float = 3.14159` |
| `forge` | `forge User { name: str = "" }` |
| `pulse` | `pulse rank(score: int) -> str { ... }` |
| `nexus` | `nexus Speaker { speak() -> str }` |
| `impl` | `impl Speaker for Lion { ... }` |
| `enum` | `enum Shape { Circle(float)  Rect(float, float) }` |
| `realm` | a nested realm, covered next |

Grouping by realm is a design tool. Put the types, constants and pulses
that change together in one realm, and the path at each call site tells
the reader which part of the program is speaking. Give members distinct,
descriptive names — `Billing::invoice_total` and `Shipping::parcel_weight`
read better than two members both called `total`, and the realm path
then reinforces the meaning instead of carrying it alone.
