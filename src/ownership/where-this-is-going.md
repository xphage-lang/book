# Where this is going

Today the model is `own`/`ref`/`mut_ref` qualifiers with value semantics,
bounds-checked containers, the move/borrow checks above, capsule arena
regions, generational handles, tri-modular trust zones that confine
FFI, `unsafe` and ambient authority to the Engine zone, and
compiler-controlled layout with proof-based check elimination, Echo
structured concurrency with compile-time data-race checks,
declared FFI contracts with a callback lifetime guard, an
executable formal core for a subset of the language (typing and
ownership rules with small-step semantics, invariant-checked on
generated programs and differentially tested against every
backend — a proof sketch, not a mechanized proof), and
profile-guided layout/allocation. That completes the
seven-phase Lysogen Memory Model plan, and v0.3.2 deepens it:
automatic capsule placement, linear-scan register allocation
in Lysogen native, cheap integer-id PGO counters, deeper
bounds-check elimination, a widened formal core, and
container round-trip provenance — measured in
[The Lysogen Memory Model](../lysogen-memory-model.md)
chapter. The
stated direction is to deepen the guarantees behind that same simple
surface — toward Rust level or close, without letting the learning
curve climb to Rust's. The surface you are learning in this chapter
is the surface that stays; each release strengthens what stands
behind it.
