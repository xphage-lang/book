# Echo safety, FFI contracts and the formal core

## Phase 6: Echo structured concurrency (v0.2.9)

An Echo is a cancellable unit of work on an OS thread. Phase
6 makes its lifetime structural: an **`EchoScope`** is a
nursery — children spawned into the scope belong to the
parent, and no child outlives it.

```xphage
{{#include ../../examples/64-lysogen-echo-scope.xp}}
```

```text
1
2
```

`echo_scope_join(scope)` waits for every child in spawn
order, frees each one, and returns the results.
`echo_scope_cancel_join(scope)` first signals cooperative
cancellation to all children, then joins and frees them
deterministically — the cleanup path when the parent is
abandoning the work. Each child receives its cancellation
token; cancellation is cooperative and cannot preempt running
code or interrupt a blocking call. Join a scope exactly once.

The compiler proves the sharing side where it can see it: a
child touching a mutable global or `flux` is **XP3015**, and
capturing a `ref`/`mut_ref` alias or a raw pointer is
**XP3016**. Snapshot captures, immutable globals, channels,
atomics, mutexes and generational handles cross freely —
communicate through those instead of shared mutable state.

## FFI contracts: declare the boundary

An `extern` pulse may declare what its boundary promises:

```xphage
extern "C" pulse read_buf(p: *mut u8, n: int) -> int
    contract { nonnull(p) length(p, n) owner(caller)
               free(none) thread(safe) callback(scoped) }
```

A malformed contract, or a call site that provably violates
it — a literal null into `nonnull`, a negative length — is
**XP3017**. A pointer or callback `extern` with no contract
warns **XP3018**, so undeclared boundaries are visible rather
than silent. `~link "ffi"` guards the runtime side: a stored
callback wrapped with `ffi_callback_new` stops running its
work after `ffi_callback_revoke` (late calls return -1), and
`ffi_require_len` / `ffi_require_nonnull_word` check wrapper
values at run time. `--unsafe-report` counts FFI contracts,
uncontracted pointer/callback externs and spawn sites per
zone, alongside the Phase 4 surface.

Together with trust zones this is the capability story:
dangerous capability lives in Engine, its boundary is
declared in a contract, and the whole trusted surface fits in
one report you can audit by eye.

## Phase 7 (first half): a formal core you can run (v0.3.0, widened in v0.3.2)

The formal core (`docs/formal-core.md` in the compiler
repository) is a small, precisely defined subset of XPhage —
`int`/`bool`/`str`/`Vec<int>`/`unit` and a forge record with
scalar fields; `let`/sequence/assign/`if`/`while`/`probe`/
`capsule`; `own`/`ref`/`mut_ref`/`plain` calls — with typing
and ownership rules and a small-step operational semantics.
The rules map to the diagnostics you already know: XP3001
use-after-move, XP3002 borrow conflict, XP3003 write through
`ref`, XP3004 move in a loop, XP3005 return origin, XP3009
capsule escape. The document states progress and preservation
— a well-typed core program never gets stuck except at the
defined panics, and every reachable cell stays live and
correctly typed — with a proof sketch.

The core is **executable**, which is what keeps it honest.
`make check-formal` generates random well-typed core
programs, steps them on the abstract machine checking the
safety invariant after every step, translates each program to
`.xp`, and requires the transpiler, XIL, Lysogen and LLVM
backends to agree with the machine. Since v0.3.2 the core
also covers `str`, the scalar-field forge record and the
XP3005 return-origin rule, guarded by 186 negative-fuzz and
200 mutation-fuzz programs that keep the checker rejecting
what the rules reject.

It has already earned its keep: the differential test
generates wildcard probe arms in any position, and found that
a wildcard arm that was not last made one backend emit
invalid code while the others ran it. First-match semantics —
arms after `_` are unreachable — is now identical on every
backend, pinned by a golden case, and preserved under PGO
arm reordering since v0.3.1.

The claim is stated precisely, the same way in every release:
the core is a subset, the proof is a sketch checked by
generated programs rather than a mechanized proof in a proof
assistant, and the backends are differentially tested, not
verified. What that buys you is concrete: the rules are
written down exactly, and the compiler is continuously tested
against them.
