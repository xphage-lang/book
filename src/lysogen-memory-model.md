# The Lysogen Memory Model

Lysogen is the name of XPhage's memory model — and of the
native backend that implements it most directly. This chapter
is the whole model in one place: the seven phases that built
it (v0.2.4 through v0.3.0), and the deepening release
(v0.3.2) that closed the measured gaps an audit found in
them, and the proof-deepening release (v0.3.3).

The design goal never changed across those releases:
**Rust-level performance and memory safety behind a
deliberately medium learning curve.** The surface you write
stays small — value semantics by default, `own` / `ref` /
`mut_ref` at pulse boundaries, and **no lifetime annotations
in ordinary code**. Everything in this chapter is machinery
the compiler runs behind that surface: analysis that proves
where values may go, regions that release memory in bulk,
handles that make stale references unrepresentable, zones
that confine dangerous capability, layout the compiler
controls, structured concurrency with declared FFI contracts,
and a formal core that states the rules precisely enough to
test the compiler against them.

## The seven phases at a glance

| Phase | Release | What it added | You write |
|---|---|---|---|
| 1 Proof foundation | v0.2.4 | alias, provenance and escape analysis with per-pulse ownership summaries; XP3008, XP2078 | nothing new |
| 2 Capsule ownership | v0.2.5 | `capsule` arena regions, escape inference, `--allocation-report`; XP3009 | `capsule name { ... }` where bulk release helps |
| 3 Generational handle | v0.2.6 | `world` module: `World<T>` slot table, `Handle<T>` identity | `~link "world"` for graph-shaped data |
| 4 Trust zone | v0.2.7 | `.xh` / `.xui` capability zones, Engine holds FFI and `unsafe`; XP3010–XP3014 | the tri-modular files you already have |
| 5 Layout and check elimination | v0.2.8 | compiler-controlled layout, proof-based bounds-check removal, `--layout-report` | nothing new |
| 6 Echo and FFI safety | v0.2.9 | `EchoScope` nurseries, data-race proof XP3015/XP3016, FFI contracts XP3017/XP3018, `ffi` module | `echo_scope_*`, `contract { ... }` on `extern` |
| 7 Formal core and PGO | v0.3.0 | executable core semantics (`make check-formal`), profile-guided layout/allocation | `--pgo-generate` / `--pgo-use` when profiling |
| Deepening | v0.3.2 | automatic capsule placement, linear-scan register allocation, cheap PGO counters, deeper check elimination, widened formal core, container round-trip provenance | `--no-auto-capsule` only if you want out |
| Proof deepening | v0.3.3 | Send/Sync structural inference, inference-first region polymorphism, Polonius-style loan liveness XP3020/XP3021, orphan rule across packages XP2022/XP2023, widened Lean 4 mechanized core | nothing new |

Read the phase sub-chapters for the detail; this page is the
map. Two habits hold across all of it:

- **The compiler teaches.** Every rule has a numbered
  diagnostic — XP3001 through XP3018 — and
  `xphage --explain XPxxxx` prints the long form: what rule
  was broken, why it exists, and the fix it suggests.
- **Claims are measured.** Performance numbers in this
  chapter come from `benchmarks/RESULTS.md` in the compiler
  repository (median of 5 runs, checksums required to agree),
  never from estimates.

## How the pieces fit

Think of a value's life as four questions, each owned by a
different part of the model:

1. **Who may use it, and for how long?** The ownership
   checker (Phase 1) tracks moves, borrows, provenance and
   escape through per-pulse summaries, so a borrow's origin
   is known at every use.
2. **When is its memory released?** Value semantics free
   deterministically; capsules (Phase 2, and automatically
   since v0.3.2) release a whole region at once; handles
   (Phase 3) let a `World<T>` own graph data while names for
   it stay copyable and stale-proof.
3. **Where may dangerous capability live?** Trust zones
   (Phase 4) confine FFI, `unsafe`, raw pointers and ambient
   authority to the Engine zone; FFI contracts (Phase 6)
   declare what crosses that boundary.
4. **How is it laid out, and which checks remain?** Layout
   and check elimination (Phase 5) plus PGO (Phase 7) decide
   physical placement and remove only the checks a proof
   makes redundant.

The formal core (Phase 7, widened in v0.3.2) states the
typing and ownership rules for a core subset of the language
with a small-step semantics, and the compiler is
differentially tested against that machine on generated
programs. It is a subset with a proof sketch, checked by
execution — the honest claim, stated the same way in every
release since v0.3.0.

## In this chapter

- [Proof foundation and capsule ownership](lysogen-memory-model/proof-and-capsules.md)
- [Generational handles and trust zones](lysogen-memory-model/handles-and-zones.md)
- [Layout, check elimination and PGO](lysogen-memory-model/layout-checks-pgo.md)
- [Echo safety, FFI contracts and the formal core](lysogen-memory-model/echo-ffi-formal-core.md)
- [The v0.3.2 deepening, measured](lysogen-memory-model/deepening-measured.md)
- [Diagnostics reference: XP3001–XP3018](lysogen-memory-model/diagnostics.md)
