# Nexuses: Shared Behaviour

A `nexus` is XPhage's trait: a named set of methods that a type can
promise to provide. Forges from Chapter 5 say what data a type holds; a
nexus says what a type can *do*. Once several types implement the same
nexus, generic code can work with any of them, confident that the promised
methods exist.

## Defining a nexus and implementing it

```xphage
{{#include ../examples/07-nexus-trait.xp}}
```

```text
Rex says Woof on 4 legs
Tom says Meow on 4 legs
```

The nexus declares three methods every animal must provide — `speak`,
`name` and `legs` — and a fourth, `describe`, that comes with a default
body:

```xphage
nexus Animal {
    speak() -> str
    name() -> str
    legs() -> int
    describe() -> str { return f"{self.name()} says {self.speak()}" }
}
```

Two details of spelling matter. Inside `nexus` and `impl ... for` blocks,
methods omit the `pulse` keyword, and `self` is implicit — you write
`speak() -> str`, not `pulse speak(self) -> str`, and inside a body you
refer to `self.name()` directly. (Inherent `impl` blocks from Chapter 5
keep `pulse` and explicit `self`; the nexus form is deliberately lighter.)

A type joins the nexus with `impl Nexus for Type`, providing a body for
each required method:

```xphage
impl Animal for Dog {
    speak() -> str { return "Woof" }
    name() -> str { return self.name }
    legs() -> int { return 4 }
}
```

`Cat` does the same with its own answers. Note that neither impl writes
`describe`: the default body from the nexus is inherited, and because it is
written in terms of `name()` and `speak()`, it does the right thing for
both animals. An impl may override a default method when the shared
behaviour is not quite right for that type; when it does not, the default
stands.

Default methods are how a nexus grows without burdening every implementor.
Write the common behaviour once, in terms of the required methods, and each
type gets it for free.

## Nexus bounds on generic pulses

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

Chapter 11 covers generics in full. For now, the pattern to remember is:
declare the behaviour in a nexus, implement it per type, and state the
bound wherever generic code relies on it.

## Forge, nexus, or both?

The two tools answer different questions, and real types often use both:

- A **forge** answers *what does this value hold?* — fields, types,
  defaults.
- An inherent **`impl`** answers *what can this specific type do?* —
  methods only it needs.
- A **nexus** answers *what do these types have in common?* — behaviour
  generic code can rely on, whoever provides it.

Reach for a nexus when you find yourself writing the same pulse twice for
two types, or when you want to state a contract — "anything that can speak,
be named and count its legs can be introduced" — and let types opt in.

## Summary

A nexus declares methods, optionally with default bodies; `impl Nexus for
Type` provides them, with `pulse` omitted and `self` implicit; and a bound
such as `<T: Animal>` lets generic pulses rely on the promise. Next we
turn from shared behaviour to values that come in several shapes: enums
and pattern matching.
