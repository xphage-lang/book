# Generational handles and trust zones

## Phase 3: generational handles for graph data (v0.2.6)

Tree ownership cannot express graphs, scenes, entity worlds
or UI node trees, where objects reference each other in
cycles. For that, `~link "world"` gives a **generational
handle**: a small copyable value — slot index + generation +
world tag — naming an object owned by a `World<T>` slot
table. No lifetime annotation, no raw pointer, no GC, no
reference counting.

```xphage
{{#include ../../examples/62-lysogen-world.xp}}
```

```text
10
false
true
30
20
```

Removing a value bumps its slot's generation, so every older
handle to that slot is stale forever — even after the slot is
reused by a new value, as above: the old handle `a` never
reads the new occupant `c`. `world_get` returns an `Option`
(`None` when stale, foreign or null), `world_alive` returns
`false`, `world_set`/`world_update`/`world_remove` report
failure, and `world_require` panics naming the handle when
absence is a bug. Each world carries a unique tag and every
handle carries its world's tag, so a handle presented to a
different world is rejected the same way. `Handle<Player>`
cannot be passed where `Handle<Enemy>` is expected (XP2013).
Values are read by copy; write through `world_set` or
`world_update`, so two handles never yield two mutable
aliases of one slot. The rest of the surface: `world_len`,
`world_is_empty`, `world_clear` (stales every outstanding
handle), `world_handles` (snapshot of live handles),
`handle_null<T>()`, `handle_is_null`, `handle_eq`.

The module is ordinary XPhage source, so semantics are
identical on transpiler, XIL, LLVM and Lysogen. Internally
`World<T>` is a struct-of-arrays slot table — slots,
generations and the free list are separate columns — so the
hot generation check streams its own cache lines (Phase 5
layout, next sub-chapter).

## Phase 4: trust zones — capability lives in Engine (v0.2.7)

The tri-modular file types are also **trust zones**: each
zone holds only the capability it needs, and the compiler
verifies it.

| File | Zone | Capability |
|---|---|---|
| `.xh` | Logic | Declarations and pure logic. No FFI, no `unsafe` or raw pointers, no shell, environment, filesystem or network access. |
| `.xui` | UI | Declarative screens and `flux` state. The same limits as Logic, and no mutable alias entering or leaving a pulse signature. |
| `.xp0` | Engine | Full capability: `extern` FFI, raw buffers, `unsafe`, platform shell — behind safe pulse signatures. |
| `.xp` | Beginner | All layers in one file, every capability allowed. |

The idea is least privilege. Logic that cannot touch the
shell, the environment or a raw pointer is logic you can
test, cache and reason about. The dangerous capability still
exists — it just lives in one auditable place, the Engine
zone, and crosses back into Logic and UI through ordinary
signatures.

Data crosses a zone boundary in five ways: **value copy**
(the default, under value semantics), **`own` transfer**,
**`ref` share** (an immutable borrow for the call),
**generational handle**, and **FFI capsule** (an `extern`
declaration in Engine wrapped by a safe pulse). What does
not cross is an undeclared mutable alias: returning `mut_ref`
from a Logic or UI pulse, or taking a `mut_ref` parameter
into UI, is **XP3014**. A `mut_ref` parameter into Logic is
different — a declared lend, the caller keeps ownership, and
it stays legal; the standard library API uses it throughout.

The five diagnostics:

- **XP3010** — declaring or calling a user `extern` pulse
  outside Engine.
- **XP3011** — an `unsafe` block or a raw pointer
  (`*mut T`, `*const T`, `&x`, `*p`) outside Engine.
- **XP3012** — ambient authority outside Engine: `bypass` and
  `proc` (shell), `env` (environment), `glob` (filesystem),
  `ether` (network). Power that does not appear in a
  signature is exactly what a trust zone exists to confine;
  pass the value in as data from Engine instead.
- **XP3013** — a declaration in the wrong layer: top-level
  execution in `.xh` or `.xui`, or a UI declaration in `.xh`.
- **XP3014** — a mutable alias crossing a zone, as above.

Findings are **warnings by default** in Logic and UI, and
silent in `.xp` and `.xp0` — no existing project stops
building. When a project is ready to enforce the boundary,
`xphage build --zone=strict logic.xh app.xui main.xp0`
promotes every finding, including in `.xp`, to an error;
`--zone=off` silences them. `xphage --unsafe-report` prints,
per file and zone, the extern declarations and calls,
`unsafe` blocks, raw pointers, ambient authority, `flux`
state, zone-crossing calls and cross-zone `flux` writes, so
the trusted surface can be audited at a glance. The standard
library is the trusted implementation layer: its extern
surface is counted in the report and never warned about, and
calling a standard-library extern API such as math `sqrt` is
ordinary API use, not a finding.

The check is syntactic, runs identically before every
backend, and adds no runtime cost to the generated program.
