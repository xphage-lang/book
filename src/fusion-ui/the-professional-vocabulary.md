# The professional vocabulary

v0.2.2 completes the vocabulary a professional app needs, in
XPhage style rather than as a clone of another framework:

- **Components**: `forge ProfileCard(name: str, role: str) { ... }`
  defines a reusable component with props; use it like a built-in:
  `ProfileCard("Nahid Hasan", "AeonCoreX")`.
- **Conditional rendering**: `probe show_details { ... } diverge { ... }`
  renders one branch or the other from a `flux` condition.
- **Lists**: `repeat(2) { ... }` renders a block repeatedly, and
  `Stream(row_h: 52) { ... }` is a lazy virtualised list that
  only materialises the visible window.
- **App structure**: `BeamBar("Fusion") { ... }` is the app bar
  (with action triggers), `NavOrbit { Trigger("Home") ... }` is
  tabs/bottom navigation.
- **Overlays**: `Veil` (dialog), `Rise` (bottom sheet) and `Fan`
  (menu).
- **Controls**: `Tick` (checkbox), `Choice` (radio, with
  `group:`), `PulseBar(value: 65)` (progress), `Tag` (chip),
  `Halo("NH", size: 48)` (avatar), `Beacon("3")` (badge),
  `Probe("Search...")` (search field) and `Glyph("search")`
  (vector icon — no icon font). `Divider()` lowers to the real
  engine divider.

```xphage
~link "fusion-ui"

flux count: int = 0
flux show_details: bool = true

atom card = weave().fill_width().corner_radius(16).padding(14, 16).theme(surface).elevation(2)

forge ProfileCard(name: str, role: str) {
    Signal(card) {
        OrbitH {
            Halo("NH", size: 48)
            Spacer(12)
            Orbit {
                Vision(name).type(subtitle, semibold)
                Vision(role).type(body).color("#8A8AA3")
            }
            Spacer(weight: 1)
            Beacon("3")
        }.align(center)
    }
}

fusion App {
    Scaffold {
        top_bar: BeamBar("Fusion") {
            Spacer(weight: 1)
            Trigger("Save") { emit "save" }
        }
        content: Orbit(weave().padding(16, 20).gap(12).theme(background)) {
            ProfileCard("Nahid Hasan", "AeonCoreX")
            Probe("Search apps...") { absorb "on_search" }.fill_width()
            Tick("Wi-Fi", true) { absorb "wifi" }
            Choice("Dark", group: 1, on: true) { absorb "theme_dark" }
            PulseBar(value: 65).fill_width()
            probe show_details {
                Vision(f"Count: {count}").type(title, bold)
            } diverge {
                Vision("Hidden").type(body)
            }
            Stream(row_h: 52) {
                Vision("Alpha")
                Vision("Beta")
            }.weight(1)
            Trigger("+") { emit "increment" }
        }
        bottom_bar: NavOrbit {
            Trigger("Home") { emit "nav_home" }
            Trigger("Profile") { emit "nav_profile" }
        }
    }
}

absorb "increment" { count = count + 1 }
```

## Typography and theme weave modifiers

Beyond layout and colour, `weave()` chains carry typography and
theme: `.type(caption|body|subtitle|title|headline|display,
regular|medium|semibold|bold)`, `.font_size()`, `.font_weight()`
and `.letter_spacing()`; `.theme(surface|primary|background|
border|error|success)` picks a theme role instead of a raw
colour, so light/dark switching restyles the tree. The same
chain carries `.shadow()`, `.elevation()`, `.alpha()`,
`.rotate()`, `.scale()`, `.translate()` and `.disabled()`, and
text fields take `.keyboard()` and `.multiline()`.

Vocabulary the lowering cannot express yet (for example
`strand`, Canvas/Layer, Toggle/Slider flux bindings) is a hard
**XP2100** error naming the construct — never a silent
approximation. `xphage --explain XP2100` explains the rule.
