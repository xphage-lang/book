# Diagnostics reference: XP3001–XP3018

Every Lysogen rule has a numbered diagnostic with a teaching
fix. `xphage --explain XPxxxx` prints the long form of any
code; this page is the map from code to phase.

## Ownership and provenance (Phase 1, deepened in v0.3.2)

| Code | Rule |
|---|---|
| XP3001 | Use of a moved value. Borrow with `ref`, copy, or make a fresh value. |
| XP3002 | Borrow conflict: the same variable borrowed twice in one call where one borrow is `mut_ref`. |
| XP3003 | Write through a read-only `ref` parameter. |
| XP3004 | Move in a loop, where the next iteration would reuse the moved value. |
| XP3005 | Return origin: returning a `ref` to a local, by-value parameter, temporary, forwarded borrow, container element, or a value stored into a container from a local. Own the copy instead. |
| XP3006 | Moving a borrowed value into an `own` parameter, binding, field, payload or return. |
| XP3007 | Stored borrow: `ref`/`mut_ref` in a forge field, enum payload, global, generic argument or tuple element. Borrows live at boundaries only. |
| XP3008 | Mutating or moving a container while iterating it, or using a borrow after its origin moved. Iterate a snapshot. |
| XP2078 | `for` over a Map, Set, `str` or scalar. Use `keys()`/`values()`/`to_vec()` snapshots. |

## Capsules (Phase 2)

| Code | Rule |
|---|---|
| XP3009 | Capsule escape: an aggregate allocated in a capsule assigned, returned, stored, or passed somewhere it would outlive the region. Extract a scalar, copy bytes out, or move the capsule outward. |

## Trust zones (Phase 4)

| Code | Rule |
|---|---|
| XP3010 | User `extern` FFI declared or called outside the Engine zone. |
| XP3011 | `unsafe` block or raw pointer outside Engine. |
| XP3012 | Ambient authority outside Engine: `bypass`/`proc`, `env`, `glob`, `ether`. Pass the value in as data. |
| XP3013 | Declaration in the wrong layer: execution in `.xh`/`.xui`, UI declaration in `.xh`. |
| XP3014 | Mutable alias crossing a zone: `mut_ref` returned from Logic/UI, or taken into UI. |

Zone findings are warnings by default and errors under
`--zone=strict`; `--unsafe-report` audits the whole surface.

## Echo and FFI (Phase 6)

| Code | Rule |
|---|---|
| XP3015 | An Echo child touching a mutable global or `flux`. Communicate through channels, atomics, mutexes or handles. |
| XP3016 | An Echo child capturing a `ref`/`mut_ref` alias or raw pointer. Capture a snapshot instead. |
| XP3017 | Malformed FFI contract, or a call site that provably violates it. |
| XP3018 | Pointer/callback `extern` with no contract (warning). Declare the boundary. |

## The reports that go with them

- `xphage --allocation-report file.xp` — escape
  classification per aggregate binding, capsule placements
  (explicit and automatic).
- `xphage --layout-report file.xp` — forge/enum layout,
  hot/cold and struct-of-arrays candidates, FFI layout
  contract, bounds checks proven redundant; with
  `--pgo-use`, the allocation/cache report.
- `xphage --unsafe-report files...` — per-zone externs,
  `unsafe`, raw pointers, ambient authority, FFI contracts
  and spawn sites.
- `xphage --explain XPxxxx` — the long form of any
  diagnostic above.
