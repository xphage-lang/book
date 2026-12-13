# Tuples

A tuple groups a fixed number of values of possibly different types into
one value. Write the values in parentheses, and reach each element by
its position — `.0`, `.1`, `.2`:

```xphage
{{#include ../../examples/56-tuples.xp}}
```

```text
quotient=3 remainder=2
1
one
true
```

The tuple type is written the same way: `(int, int)` is a pair of
integers, `(int, str, bool)` a triple. The classic use is returning more
than one value from a pulse, as `divmod` does — quotient and remainder
travel together, and the caller reads them by position.

Tuples are for small, short-lived groupings where position is meaning
enough: a quotient and a remainder, a key and a value, coordinates.
When the values deserve names, or the grouping travels far through the
program, define a `forge` instead — named fields document themselves in
a way `.0` and `.1` cannot. The rule of thumb: tuple at the boundary of
one pulse, forge everywhere else.
