# Two architectures, by design

XPhage has two intentional architectures, and neither is an afterthought:

- **`.xp` single file** — the beginner on-ramp. Everything in one file; start here, as every example so far has done.
- **Tri-modular** — three layers for growing projects: `.xh` for Logic, `.xui` for UI, and `.xp0` for Engine (execution).

```sh
xphage main.xp                  # single file
xphage models.xh main.xp0       # logic + execution layers
xphage split main.xp            # split a .xp into .xh + .xui + .xp0
```

The idea mirrors how real systems separate concerns. Logic — types and definitions — lives in `.xh`. The interface lives in `.xui`. Execution — the code that runs and drives the program — lives in `.xp0`. A `.xp` file is internally separated into those same Logic, UI and Execution layers and reassembled in that order, which is why the two architectures are one language, not two: the single file is the layers folded together, and `xphage split` unfolds them when the project asks for structure.

The compiler validates the layers. An execution statement in a `.xh` Logic file, or a UI declaration outside `.xui`, draws a diagnostic pointing you to the right layer — the compiler teaches the architecture as you use it, rather than leaving it as a convention in a README. And the layers compose pragmatically: a self-sufficient `.xp` compiles standalone, while a project can pass its layer files together, as in `xphage models.xh main.xp0` above.

Start in one file. Split when the project asks for structure — not before. The on-ramp and the architecture are the same road at different mile markers.

## Declaring in `.xh`, defining in `.xp0`

The layers also split a single pulse across files: declare its
signature in the `.xh` Logic layer and give the body in the
`.xp0` Engine layer, and the compiler merges the two into one
definition.

```xphage
// models.xh — the declaration
pulse area(width: int, height: int) -> int
```

```xphage
// main.xp0 — the definition and the program
pulse area(width: int, height: int) -> int {
    return width * height
}

pulse main() {
    beam area(6, 7)
}
```

The declaration is a contract: if it disagrees with the
definition on async-ness, type parameters, parameter types or
return type, the compiler reports `error[XP2021]` and shows both
signatures (`xphage --explain XP2021` explains the check). Two
bodies for one pulse remain a duplicate definition, and a
signature with no body anywhere stays declared-only.