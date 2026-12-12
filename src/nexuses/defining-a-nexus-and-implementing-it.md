# Defining a nexus and implementing it

```xphage
{{#include ../../examples/07-nexus-trait.xp}}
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
refer to `self.name()` directly. (Inherent `impl` blocks from *Using Forges to Structure Data*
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
