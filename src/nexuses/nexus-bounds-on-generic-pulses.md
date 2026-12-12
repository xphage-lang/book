# Nexus bounds on generic pulses

The real payoff arrives when a pulse is generic over a nexus:

```xphage
pulse introduce<T: Animal>(a: T) -> str {
    return f"{a.describe()} on {a.legs()} legs"
}
```

Read `<T: Animal>` as "some type `T`, provided `T` implements `Animal`".
Inside the body, `a.describe()` and `a.legs()` are safe to call because
the bound guarantees those methods exist. At the call site, the type is
inferred from the argument: `introduce(rex)` works with a `Dog`,
`introduce(tom)` with a `Cat`, and the output shows both flowing through
the same code.

*Generic Types* covers generics in full. For now, the pattern to remember is:
declare the behaviour in a nexus, implement it per type, and state the
bound wherever generic code relies on it.
