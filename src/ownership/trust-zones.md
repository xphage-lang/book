# Trust zones: capability lives in Engine

XPhage projects come in two shapes. A single `.xp` file holds
everything — the beginner on-ramp, with every capability
available. As a project grows it can split into the tri-modular
files: `.xh` for logic, `.xui` for the user interface, and
`.xp0` for execution. Since v0.2.7 those file types are also
**trust zones**: each zone holds only the capability it needs,
and the compiler verifies it.

| File | Zone | Capability |
|---|---|---|
| `.xh` | Logic | Declarations and pure logic. No FFI, no `unsafe` or raw pointers, no shell, environment, filesystem or network access. |
| `.xui` | UI | Declarative screens and `flux` state. The same limits as Logic, and no mutable alias entering or leaving a pulse signature. |
| `.xp0` | Engine | Full capability: `extern` FFI, raw buffers, `unsafe`, platform shell — behind safe pulse signatures. |
| `.xp` | Beginner | All layers in one file, every capability allowed. |

The idea is least privilege. Logic that cannot touch the shell,
the environment or a raw pointer is logic you can test, cache
and reason about. The dangerous capability still exists — it
just lives in one auditable place, the Engine zone, and crosses
back into Logic and UI through ordinary signatures.

## How data crosses a zone

Data crosses a zone boundary in five ways:

- **value copy** — the default, under value semantics;
- **`own` transfer** — ownership moves to the other zone;
- **`ref` share** — an immutable borrow for the call;
- **generational handle** — a `Handle<T>` naming a value in a
  `World<T>` slot table, for graph and scene data;
- **FFI capsule** — an `extern` declaration in Engine, wrapped
  by a safe pulse.

What does not cross is an undeclared mutable alias. Returning
`mut_ref` from a Logic or UI pulse, or taking a `mut_ref`
parameter into UI, is diagnostic **XP3014**: another zone would
hold a mutable alias of data it does not own. A `mut_ref`
parameter into Logic is different — that is a declared lend,
the caller keeps ownership, and it stays legal. The standard
library API uses it throughout.

```xphage
// clean_logic.xh — Logic zone
forge ZonePoint { x: int  y: int }
pulse zone_total(p: ref ZonePoint) -> int { return p.x + p.y }
pulse zone_bump(v: mut_ref Vec<int>) { v.push(1) }
```

```xphage
// clean_ui.xui — UI zone
flux zone_title: str = "Home"
pulse zone_title_len() -> int { return zone_title.len() }
```

```xphage
// clean_main.xp0 — Engine zone: FFI lives here
extern "C" pulse abs(x: i32) -> i32
pulse main() -> int {
    atom p = spawn ZonePoint { x: 20, y: 22 }
    shadow xs: Vec<int> = spawn Vec<int> {}
    zone_bump(xs)
    beam zone_total(p) + xs.len() + zone_title_len() + cast(abs(-1), int)
    return 0
}
```

```console
$ xphage clean_logic.xh clean_ui.xui clean_main.xp0
48
```

## The five diagnostics

- **XP3010** — declaring or calling a user `extern` pulse
  outside Engine.
- **XP3011** — an `unsafe` block or a raw pointer
  (`*mut T`, `*const T`, `&x`, `*p`) outside Engine.
- **XP3012** — ambient authority outside Engine: `bypass` and
  `proc` (shell), `env` (environment), `glob` (filesystem),
  `ether` (network). Power that does not appear in a signature
  is exactly what a trust zone exists to confine; pass the
  value in as data from Engine instead.
- **XP3013** — a declaration in the wrong layer: top-level
  execution in `.xh` or `.xui`, or a UI declaration in `.xh`.
- **XP3014** — a mutable alias crossing a zone, as above.

Each one explains itself: `xphage --explain XP3014` prints the
long form, and the editor surfaces Logic and UI findings while
you type.

## Warnings first, strict when you are ready

Trust zones are a migration, not a breaking change. Findings
are **warnings by default** in Logic and UI, and silent in
`.xp` and `.xp0` — no existing project stops building. When a
project is ready to enforce the boundary:

```console
$ xphage build --zone=strict logic.xh app.xui main.xp0
```

promotes every finding, including in `.xp`, to an error.
`--zone=off` silences them.

To audit where the trusted surface actually is:

```console
$ xphage --unsafe-report clean_logic.xh clean_ui.xui clean_main.xp0
```

prints, per file and zone, the extern declarations and calls,
`unsafe` blocks, raw pointers, ambient authority, `flux`
state, zone-crossing calls and cross-zone `flux` writes. The
standard library is the trusted implementation layer: its
extern surface is counted in the report and never warned
about, and calling a standard-library extern API such as math
`sqrt` is ordinary API use, not a finding.

The check is syntactic and runs identically before every
backend — transpiler, XIL, LLVM and Lysogen — so it adds no
runtime cost to the generated program. It is capability
placement, not yet a lifetime proof: a safe signature can
still wrap a wrong FFI contract inside Engine, which is why
the report exists — so that surface stays small enough to
audit by eye.
