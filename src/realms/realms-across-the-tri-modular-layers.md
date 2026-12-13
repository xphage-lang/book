# Realms across the tri-modular layers

Realms and the tri-modular architecture compose. In a tri-modular
project, the Logic layer (`.xh`) declares the realm and its members, and
the Engine layer (`.xp0`) uses them by path:

```xphage
// models.xh — Logic
realm Geometry {
    const PI: float = 3.14159

    forge Vector2 {
        x: float = 0.0
        y: float = 0.0
    }

    pulse length_sq(v: Geometry::Vector2) -> float {
        return v.x * v.x + v.y * v.y
    }
}
```

```xphage
// main.xp0 — Engine
use Geometry::length_sq

atom v = spawn Geometry::Vector2 { x: 3.0   y: 4.0 }
beam f"len_sq={length_sq(v)}"
```

This prints `len_sq=25`. The realm gives the Logic layer a named
surface — `Geometry::Vector2`, `Geometry::length_sq` — and the Engine
layer speaks to that surface by path, exactly as it would in a single
`.xp` file. A self-sufficient `.xp` and the split `.xh` + `.xp0` pair
produce the same program; the realm structure survives the split
unchanged, which is why organising by realm early costs nothing later.

Choose realms by domain, not by file: `Geometry`, `Billing`, `Zoo`.
Files and layers decide where code is stored and validated; realms
decide what its names mean.
