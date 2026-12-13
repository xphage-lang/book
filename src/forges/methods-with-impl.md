# Methods with `impl`

Data alone is only half a type. An `impl` block adds inherent methods —
pulses that belong to the forge:

```xphage
impl User {
    pulse describe(self) -> str {
        return f"{self.name} (score {self.score})"
    }
    pulse points_to(self, target: int) -> int {
        return target - self.score
    }
}
```

Inside an inherent `impl`, methods keep the `pulse` keyword and take `self`
as their first parameter. Through `self`, a method reads the value's
fields: `describe` formats the name and score, and `points_to` computes how
far the user is from a target score. You call methods with dot notation on
a value — `alice.describe()`, `alice.points_to(100)` — and the value itself
is passed as `self` for you.

Methods are where a forge's rules live. Instead of scattering
`target - user.score` arithmetic across the program, you write it once,
name it, and every caller gets the same behaviour. When the rule changes,
there is exactly one place to change it.

## Chaining calls

Method calls chain, including on the result of another call. A
pulse that returns a forge hands back a value you can call
methods on immediately:

```xphage
forge Counter {
    n: int = 0
}

impl Counter {
    pulse bumped(self) -> Counter {
        return spawn Counter { n: self.n + 1 }
    }
    pulse value(self) -> int {
        return self.n
    }
}

pulse make() -> Counter {
    return spawn Counter { n: 40 }
}

pulse main() {
    beam make().bumped().bumped().value()
}
```

This prints `42`. Each call in the chain works on the value the
previous one returned — values, as everywhere in XPhage, so a
mutating method called on a call result mutates that result,
not whatever it was read from.
