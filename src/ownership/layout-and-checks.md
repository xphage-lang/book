# Layout and check elimination

Since v0.2.8 the compiler also controls how your data sits in
memory — Phase 5 of the Lysogen Memory Model. You write no new
syntax and add no annotations. The layout rules are stable, and
the checks that disappear are only the ones the compiler can
prove redundant.

## Layout you can rely on

On the native backends a forge is one 8-byte word per field, in
**declaration order**, on every backend. Fields are never
reordered. That is a deliberate contract: a forge crossing an
`extern` boundary keeps a stable C layout, and a serialized
format cannot drift between compiler versions.

Two containers keep their elements close:

- `Vec<T>` stores its header and the first 8 elements in **one
  allocation** (small-vector inline storage), with the element
  stream 16-byte aligned. Growing past 8 moves the elements to
  their own block; cloning is a single allocation.
- `str` keeps its header and inline buffer in one allocation
  (capacity at least 16). Copies are independent buffers, as
  value semantics require.

`World<T>` from the `world` module is already a
struct-of-arrays: slots, generations and the free list are
separate columns, so the hot generation check streams one
column instead of dragging whole entities through cache.

## Checks removed only with proof

Indexing stays bounds-checked, with the same panic contract on
every backend:

```xphage
shadow v: Vec<int> = spawn Vec<int> {}
v.push(10)
beam v[5]   // panic: Vec.get: index out of range
```

Where the compiler can **prove** `0 <= i < v.len()` — from a
dominating guard, a counted loop, a non-negative index, or an
earlier checked access of the same pair — the redundant check
is removed on the IR backends (XIL and Lysogen native). Any
intervening call or shrink (`pop`, `remove_at`, `clear`) kills
the proof, because the length may have changed. A `Map` lookup
is a key search, not an index, and is never rewritten.

Fresh single-use aggregate values also **move** instead of
cloning on the Lysogen native backend — a call result pushed
straight into a container, returned, or captured by a closure
transfers ownership once. Named values still copy, so
`q = p` followed by `q.x = 9` never changes `p`.

## Seeing it: `--layout-report`

```bash
xphage --layout-report main.xp
```

The report prints each forge and enum layout (bytes, cache
lines, field offsets with your program's own access counts),
hot/cold split candidates for large forges with cold fields,
array-of-structs to struct-of-arrays column candidates where a
`Vec<Forge>` is swept, the FFI C-layout contract (size,
alignment, field offsets) of extern-crossing forges, and how
many bounds checks were proven redundant and removed.

## Profile-guided layout (since v0.3.0)

Phase 7 adds profile-guided optimization (PGO), the same
two-step shape as LLVM/rustc PGO. Build a training binary, run
it on a representative workload, then rebuild guided by the
profile it wrote:

```bash
xphage build --pgo-generate=app.xprof -o app-train app.xp
./app-train
xphage build --pgo-use=app.xprof -o app app.xp
```

The training run counts pulse entries, probe-arm hits and Vec
spawn/push sites, plus runtime allocation counters. The guided
rebuild applies only semantics-preserving transforms, on the
shared AST before any backend sees it, so every backend runs
the same guided program:

- a Vec whose average final length was large gets a
  `reserve(avg)` right after its spawn — one allocation
  instead of the growth reallocations;
- literal probe arms are sorted hot-first (wildcard last), so
  the common case pays fewer comparisons; first-match
  semantics is unchanged;
- top-level pulses are ordered hot-first for
  instruction-cache locality.

`xphage --pgo-use=app.xprof --layout-report app.xp` is the
allocation/cache report: hot pulses, allocation counters, the
capsule peak working set in cache lines, probe order with hit
counts, and each Vec presize with its byte and cache-line
cost. A stale profile is safe — sites that no longer match
keep their un-guided form. Limits: allocation counters count
runtime (`xprt`) allocations only, training pays counter
overhead and needs a representative workload, presize needs a
single spawn site per Vec, and arm reorder applies to literal
arms only.

## Honest limits

There is no automatic hot/cold split or struct-of-arrays
transform yet — the report proves the candidate and you apply
it. There is no automatic SIMD vectorization; the layout and
alignment are ready for it. Sized-integer overflow wraps by
design, and generation checks on handles stay until a proof
can remove them.
