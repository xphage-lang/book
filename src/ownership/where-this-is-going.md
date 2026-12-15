# Where this is going

Today the model is `own`/`ref`/`mut_ref` qualifiers with value semantics,
bounds-checked containers, the move/borrow checks above, capsule arena
regions, generational handles, tri-modular trust zones that confine
FFI, `unsafe` and ambient authority to the Engine zone, and
compiler-controlled layout with proof-based check elimination, Echo
structured concurrency with compile-time data-race checks, and
declared FFI contracts with a callback lifetime guard. The
stated direction is to deepen the guarantees behind that same simple
surface — toward Rust level or close, without letting the learning
curve climb to Rust's. The surface you are learning in this chapter
is the surface that stays; each release strengthens what stands
behind it.
