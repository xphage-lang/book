# Your first screen

A screen is a `fusion Name { ... }` block. Layout is `Orbit`
(vertical), `OrbitH` (horizontal), `Signal` (card) and `Mesh`
(grid) inside a `Scaffold` with `top_bar`, `content` and
`bottom_bar` slots; leaves are `Vision` (text), `Trigger`
(button), `Input`, `Toggle`, `Slider`, `Image`, `Spacer` and
`Divider`. Styling is a `weave()` modifier chain, reusable
through `atom` styles:

```xphage
~link "fusion-ui"

flux count: int = 0

atom card = weave()
    .fill_width()
    .corner_radius(16)
    .padding(14, 16)
    .background("#1A1A2E")

fusion Home {
    Scaffold {
        content: Orbit(weave().padding(16, 20).gap(14)) {
            Signal(card) {
                Orbit {
                    Vision("Settings").color("#6C63FF")
                    Spacer(8)
                    Input("Your name") { absorb "name_changed" }.fill_width()
                    Divider()
                    Vision(f"Count: {count}").font_scale(2)
                    Trigger("+") { emit "increment" }
                }
            }
        }
    }
}

absorb "increment" { count = count + 1 }
```

The compiler lowers this itself to Fusion engine builder-API
calls — no prototype tool in the build — so
`xphage build screen.xui <Fusion engine modules>` builds
directly on every backend, and XPM builds the whole app for you
(`xpm new --template=fusion`, then `xpm run`).

## Reactive by construction: `flux` + the observer

`Vision(f"Count: {count}")` is *bound*: the compiler tracks
which `flux` variables each bound template depends on and
inlines a re-render of exactly the dependent bound nodes at each
flux assignment. When the `absorb "increment"` handler mutates
`count`, only the Count vision re-renders. There is no
hand-written or generated update pulse to call, and a vision
bound to other flux is never re-rendered. Events flow the same
way everywhere in XPhage: `emit "increment"` in the UI,
`absorb "increment" { ... }` in logic.
