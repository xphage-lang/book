# Nested realms and `use`

Realms nest. In the example from the previous page, `App` contains a
`Models` realm, and the `User` forge is reached by walking both steps:
`App::Models::User`. Nesting mirrors how larger programs are actually
organised — an application realm, inside it models, services and
utilities, each with their own members.

```xphage
realm App {
    realm Models {
        forge User { name: str = ""   score: int = 0 }
    }

    pulse rank(score: int) -> str {
        if score >= 100 { return "champion" }
        return "player"
    }
}
```

## Bringing a member into scope with `use`

Writing the full path at every call site is clear but can get long.
`use` brings one member into scope under its short name:

```xphage
use Geometry::circle_area

pulse main() {
    beam f"area={circle_area(2.0)}"
    beam f"circumference={Geometry::circumference(2.0)}"
}
```

After the `use`, `circle_area` alone means `Geometry::circle_area`,
while `circumference` is still reached by its full path. Use `use` for
the members a file calls constantly, and keep the full path for
occasional calls — the path is documentation, and removing it everywhere
removes information the reader was using.

`use` works for any member: a pulse, a forge, a constant or a nested
realm itself. It changes nothing about where the member lives; it only
gives the current file a shorter way to say its name.
