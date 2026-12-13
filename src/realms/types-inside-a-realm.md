# Types inside a realm

Forges, nexuses and impls live in realms just as pulses do, and a type
inside a realm keeps its full path as its name:

```xphage
{{#include ../../examples/55-realm-types.xp}}
```

```text
Leo says roar
1
```

Several things are happening here:

- `Zoo::Lion` is the forge's full name. Inside the realm, members write
  simply `Lion` — `announce` takes `l: Lion`, and the `impl` blocks name
  `Lion` and `Speaker` directly.
- The nexus and its implementation sit beside the type they describe, so
  the whole behaviour of the zoo's animals is in one place.
- `Self` inside an `impl` means the type being implemented, written in
  its realm-qualified form. `pulse cub(name: str) -> Self` returns a
  `Zoo::Lion`, and `spawn Self { ... }` builds one, without repeating
  the path.
- An associated function — a pulse in an `impl` with no `self` — is
  called through the type's path: `Zoo::Lion::cub("Leo")`. Realm, type
  and function each contribute one step of the address.

When a realm grows around one central type, this is the shape it takes:
the forge, its nexuses, its constructors and the pulses that operate on
it, all reachable by paths that start with the realm's name.
