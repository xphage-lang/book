# Proof foundation and capsule ownership

## Phase 1: the checker knows where values come from (v0.2.4)

The ownership chapter introduced the surface: value semantics
by default, `own` moves, `ref` borrows read-only, `mut_ref`
borrows to mutate, scalars copy and never move. Phase 1 is
the analysis underneath. For every pulse the compiler builds
an **ownership summary**: which parameters it borrows from,
what its return value's origin is, and whether anything it
receives escapes — into a global, a container, another
thread, or foreign code. Alias, provenance and escape are
tracked through those summaries, so the checks compose
across calls instead of stopping at each pulse boundary:

- A `ref` cannot be upgraded to `mut_ref`, and returning a
  `ref` to a local, a by-value parameter, a temporary or a
  forwarded borrow is **XP3005**. Summaries make this
  precise: `pick(a, b)` returning `b` borrows only `b`, and a
  pulse returning a global borrows nothing from its
  arguments.
- Moving a borrowed value — a local `ref`/`mut_ref` binding,
  a `probe` payload, a `for` element — into an `own`
  parameter, binding, field, payload or return is **XP3006**.
- Borrows cannot be stored (**XP3007**): `ref`/`mut_ref` may
  appear only at a parameter, return or local-binding
  boundary, never in a forge field, enum payload, global,
  generic argument (`Vec<ref int>`) or tuple element. Stored
  `own`, and function types that take or return `ref`, remain
  allowed.
- Mutating or moving a container while iterating it —
  directly, or while iterating a Map's `keys()`/`values()` —
  and using a borrow after its origin moved are **XP3008**.
  Iterate a snapshot copy instead. `for` iterates a Vec or a
  range only; iterating a Map, Set, `str` or scalar is
  **XP2078**, with `keys()`/`values()`/`to_vec()` as the
  snapshot spellings.
- Use of a moved value is **XP3001**, borrowing the same
  variable twice in one call where one borrow is `mut_ref`
  is **XP3002**, mutating through a read-only `ref` is
  **XP3003**, and moving a value inside a loop where the next
  iteration would reuse it is **XP3004**.

Closures capture by snapshot, including captured
`ref`/`mut_ref` parameters: the closure owns its copy, later
changes to the original do not affect it, and moves inside a
closure never move the outer local. Container bindings have
value semantics on every backend, and runtime boxes are freed
deterministically — there is no garbage collector anywhere in
the model.

Since v0.3.2 the provenance tracking also follows values
**through containers**: storing a borrow into a container or
field and reading it back no longer launders its origin.
Returning a `ref` to a container element, or to a value
stored into a container from a local, is XP3005 on every
backend, because element reads are copies and such a borrow
would dangle. Owning the element copy remains legal.

## Phase 2: capsules — regions with bulk release (v0.2.5)

Short-lived aggregates that belong together — a request, a
frame, a parse — can live in a **capsule**, a lexical arena
region released in bulk when the block ends:

```xphage
{{#include ../../examples/61-lysogen-capsule.xp}}
```

```text
nahid+aeon
10
```

Aggregates (`str`, `Vec`, `Map`, `Set`, forge, enum,
closure) allocated inside the capsule live in an arena and
are released together at the end — by fallthrough, `break`,
`continue` or scalar `return` — with no per-object free. On
the LLVM and Lysogen backends the arena is the runtime
allocator for those values; on the transpiler and XIL
backends the same scope frees C++ values deterministically at
the capsule boundary. Semantics are identical on every
backend. The name after `capsule` is documentation only and
introduces no binding; `capsule { ... }` also works.

Nothing aggregate may escape a capsule (**XP3009**):
assigning or returning one to storage declared outside,
pushing one into an outer container, passing one to a pulse
that stores it beyond the call, to an `extern` function, or
to `task_spawn`, and starting `quantum`/`absorb` inside a
capsule are all rejected with a teaching fix. Scalars and
output cross freely, and compound `str` append
(`out += body`) copies bytes into the target's own buffer, so
it is allowed. Capsules nest; an inner capsule's aggregates
may not escape into the outer capsule either.

`xphage --allocation-report file.xp` prints how the compiler
classified every aggregate binding — no-escape, capsule,
caller-escape, global-escape, thread-escape, ffi-escape —
and the allocation strategy that follows. That report is the
escape inference behind the model, made visible.

## Automatic capsule placement (v0.3.2)

Since v0.3.2 you often do not need to write the capsule. A
loop whose aggregate bindings provably never escape the
iteration is wrapped in an implicit capsule on every backend:

```xphage
{{#include ../../examples/63-lysogen-auto-capsule.xp}}
```

```text
110
```

The inference is bounded and conservative: no store into
outer storage, no free call, no unknown method, no aggregate
carried out by `return` or `break`. When in doubt, the loop
is not wrapped, and semantics never change either way. A
profitability bound keeps a single large scalar `Vec` on the
heap, where arena growth copies measured slower.
`--allocation-report` lists the placements, `-v` prints them
as they happen, and `--no-auto-capsule` opts out. Measured
numbers are in
[the deepening sub-chapter](deepening-measured.md).
