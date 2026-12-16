# Layout, check elimination and PGO

## Phase 5: the compiler controls layout (v0.2.8)

You write meaning; the compiler controls physical layout, and
you write no new syntax for it. On the native backends a
forge is one 8-byte word per field, in **declaration order**,
on every backend. Fields are never reordered. That is a
deliberate contract: a forge crossing an `extern` boundary
keeps a stable C layout (declaration order with C alignment
and padding), and a serialized format cannot drift between
compiler versions.

Two containers keep their elements close:

- `Vec<T>` stores its header and the first 8 elements in
  **one allocation** (small-vector inline storage), with the
  element stream 16-byte aligned. Growing past 8 moves the
  elements to their own block; cloning is a single
  allocation.
- `str` keeps its header and inline buffer in one allocation
  (capacity at least 16). Copies are independent buffers, as
  value semantics require.

`xphage --layout-report file.xp` makes the layout visible:
bytes and cache lines per forge and enum, per-field offsets
with your program's own access counts, hot/cold split
candidates for large forges with cold fields,
array-of-structs to struct-of-arrays column candidates where
a `Vec<Forge>` is swept field by field, the stable FFI
contract of extern-crossing forges, and how many bounds
checks were proven redundant and removed.

Fresh single-use aggregate values also **move** instead of
cloning on the Lysogen native backend — a call result pushed
straight into a container, returned, or captured by a closure
transfers ownership once. Named values still copy, so
`q = p` followed by `q.x = 9` never changes `p`.

## Checks removed only with proof

Indexing stays bounds-checked, with the same panic contract
on every backend. A Vec index bounds check is removed only
when the compiler can **prove** `0 <= i < v.len()` — from a
dominating guard against `v.len()`, a counted loop, a
non-negative index proof, or an earlier checked access of the
same pair. Any intervening call or shrink (`pop`,
`remove_at`, `clear`) kills the proof, because the length may
have changed. A `Map` lookup is a key search, not an index,
and is never rewritten.

Since v0.3.2 the proof reaches further, in two directions:

- A proven index fact **survives a call to a known pulse**
  whose ownership summary proves it cannot mutate the guarded
  storage. Facts about `ref`/`mut_ref` arguments still die at
  the call, and unknown, `extern` or closure calls still kill
  everything.
- **Counted-loop propagation** proves `v[k]` inside
  `while k < 100` under a dominating `100 <= v.len()` fact,
  so the loop body needs no per-iteration check.

Where no proof exists, the panic contract is unchanged;
`--layout-report` counts eliminated vs total checks so you
can see exactly what was proven.

## Phase 7 (second half): profile-guided layout (v0.3.0, counters cheapened in v0.3.2)

PGO follows the two-step shape LLVM and rustc made standard.
Build a training binary, run it on a representative workload,
then rebuild guided by the profile it wrote:

```bash
xphage build --pgo-generate=app.xprof -o app-train app.xp
./app-train            # representative workload; writes app.xprof on exit
xphage build --pgo-use=app.xprof -o app app.xp
```

The training binary counts pulse entries, probe-arm hits and
Vec spawn/push sites, plus runtime allocation counters
(`vec_new`, `vec_reserve`, capsule entries and peak capsule
bytes). The guided rebuild applies only semantics-preserving
transforms, on the shared AST before any backend sees it, so
every backend runs the same guided program:

- **Vec presize.** A Vec whose average final length in
  training was large gets a `reserve(avg)` right after its
  spawn — one allocation instead of the growth
  reallocations. `Vec.reserve(n)` is also available directly
  in code on every backend.
- **Hot probe arms first.** Literal arms are sorted by hit
  count, wildcard last, so the common case pays fewer
  comparisons. First-match semantics is unchanged — arms
  after a wildcard stay unreachable (the v0.3.1 fix).
- **Hot pulses first**, for instruction-cache locality.

`xphage --pgo-use=app.xprof --layout-report app.xp` is the
allocation/cache report: hot pulses, allocation counters,
the capsule peak working set in cache lines, probe order
with hit counts, and each Vec presize with its byte and
cache-line cost. A stale profile is safe — sites that no
longer match keep their un-guided form, and a profile that
matches nothing warns.

Since v0.3.2 the training counters are compile-time integer
site ids with a plain increment per hit (profile format v2;
v1 profiles still load) instead of a string-keyed runtime
call per hit. On the `probe_dispatch` benchmark the training
run measured 2229 ms before — about 11.6× the un-guided run —
and 227–337 ms per backend now, 1.17×–1.60× un-guided, with
guided speedups of 1.73×–2.99× depending on backend. The
full measured table is in
[the deepening sub-chapter](deepening-measured.md).

## Register allocation in Lysogen native (v0.3.2)

The Lysogen backend runs **linear-scan register allocation**
over liveness intervals: int-like values are cached
write-through in callee-saved registers (x86_64 rbx/r12–r15,
AArch64 x19–x26), the frame slot stays coherent so spilling
is simply not caching, and single-use temporaries are
excluded because caching them measured slower.
`XPHAGE_NO_REGALLOC=1` disables it for A/B measurement; an
int-heavy loop measured 678 ms without allocation vs 607 ms
with it on the benchmark machine.
