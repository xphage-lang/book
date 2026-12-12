# Choosing a qualifier

A practical order of preference:

1. **Reach for `ref` first.** If a pulse only needs to look at a value,
   borrow it read-only. This is the most common case and the easiest to
   reason about.
2. **Use `mut_ref` when the change is the point.** Counters, accumulators
   and in-place updates read naturally as a mutable borrow, and the caller
   sees the effect without a return value to thread back.
3. **Use `own` when the callee should take over.** If the value's job is
   finished in the caller and the callee becomes its new home, say so.

Pair this with the habit from *Common Programming Concepts* — `atom` unless you mean mutation —
and most ownership questions answer themselves while you write the
signature, before the body exists.
