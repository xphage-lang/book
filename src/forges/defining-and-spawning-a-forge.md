# Defining and spawning a forge

```xphage
{{#include ../../examples/06-forge-struct.xp}}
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
