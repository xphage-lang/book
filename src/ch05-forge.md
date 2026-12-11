# Using Forges to Structure Data

A `forge` is XPhage's struct: a named type that groups related fields
together. Where a tuple or a handful of loose variables would force you to
remember which value means what, a forge gives every piece of data a name
and a type, and lets you attach behaviour to the type with `impl`.

This chapter covers defining a forge, creating values with `spawn`, reading
and writing fields, and writing methods. The next chapter shows how forges
share behaviour through nexuses.

## Defining and spawning a forge

```xphage
{{#include ../examples/06-forge-struct.xp}}
```

```text
Alice (score 80)
alice needs 20 more points
bob: Bob, score 0, admin false
alice score now 85
```

The definition lists each field with its type and a default value:

```xphage
forge User {
    name: str = ""
    score: int = 0
    admin: bool = false
}
```

Fields are separated by whitespace and newlines, not commas. Defaults are
what make `spawn` pleasant: you supply the fields you care about, and the
rest take their defaults. `alice` sets all three fields; `bob` sets only
`name`, so his score is the default `0` and `admin` is the default `false`.

`spawn` creates a value of the forge type:

```xphage
shadow alice = spawn User { name: "Alice" score: 80 admin: true }
atom bob = spawn User { name: "Bob" }
```

Field access uses dot notation — `bob.name`, `bob.score`, `bob.admin` — and
works inside f-strings just as it does anywhere else.

## Mutability: `atom` and `shadow` still apply

Notice the bindings. `alice` is a `shadow`, so her fields may change:
`alice.score += 5` raises her score from 80 to 85, and the last line of
output confirms it. `bob` is an `atom`; his fields are read but never
written. The mutability rule from Chapter 3 applies to the whole value, not
just to simple variables — declare the binding `shadow` when you intend to
change fields, and `atom` when you do not.

## Methods with `impl`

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

## When to reach for a forge

Use a forge whenever several values travel together and mean something as a
unit: a user, a counter (as in Chapter 4), a point, a configuration. The
signs are a pulse with a long parameter list of related values, or the same
group of variables being passed around together. A forge turns that group
into a type, the type documents itself through its field names, and `impl`
gives its behaviour a home.

Keep forges focused. A forge whose fields fall into two unrelated groups is
probably two forges; splitting them makes each type easier to understand
and to reuse.

## Summary

A `forge` groups named, typed fields with defaults; `spawn` creates values,
supplying only the fields you care about; dot notation reads and — for a
`shadow` binding — writes fields; and `impl` attaches methods that operate
through `self`. Next, nexuses let different forges promise the same
behaviour.
