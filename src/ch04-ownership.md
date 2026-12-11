# Understanding Ownership

Ownership is XPhage's most distinctive feature, and for many programmers it
is the hardest idea to get used to. This chapter explains the model as it
stands today: what the rules are, how to read them in a signature, and where
the design is heading.

XPhage is built on **ownership without the pain**: value semantics by
default, explicit borrowing at function boundaries, and a compiler that
teaches rather than blocks. The direction is stated plainly — ownership and
diagnostics are being raised to Rust level or close, release by release,
while the learning curve stays medium. Ease of learning is a design
constraint, not a trade-off to sacrifice, and neither ownership nor
diagnostics should be described as Rust-level until that work is done. What
follows is the honest current state, and it is already enough to write
clear, safe programs.

## Value semantics by default

Start from the simple case. When you bind a value with `atom` or `shadow`,
that binding holds the value. Passing a plain value to a pulse passes the
value; there is no hidden sharing for you to reason about, and containers
are bounds-checked, so an out-of-range index is caught rather than reading
whatever memory happens to be next door.

The interesting question is what happens at function boundaries, where a
callee might want to read a large value without taking it, change it in
place, or take it over entirely. XPhage makes you say which, in the
signature, with one of three qualifiers:

| Qualifier | Meaning |
|---|---|
| `own T` | Takes ownership — the value is yours |
| `ref T` | Read-only borrow |
| `mut_ref T` | Mutable borrow — changes are visible to the caller |

## The three qualifiers in action

```xphage
{{#include ../examples/19-ownership-ref.xp}}
```

```text
counter after bump: 42
total via ref: 42
len via own: 3
```

Walk through it. `counter` starts at 41. `bump` takes a `mut_ref Counter`,
so `c.n += 1` inside `bump` changes the caller's value; afterwards the
counter reads 42. `read_counter` takes a `ref Counter`: it can look at
`c.n`, but its signature promises it will not change anything, and the
caller keeps full use of `counter` afterwards.

The same pattern scales to collections. `total` borrows the vector with
`ref Vec<int>` and sums its elements by index — reading without taking.
`consume` takes `own Vec<int>`: ownership of the vector crosses the
boundary, and the callee is responsible for it from there. In this small
example it simply reports the length.

## Reading a signature

The payoff is that a signature tells the whole story. Given only these
three lines, you know exactly what each pulse may do to your data:

```xphage
pulse read_counter(c: ref Counter) -> int
pulse bump(c: mut_ref Counter)
pulse consume(xs: own Vec<int>) -> int
```

No hidden aliasing, no surprise mutation. When you review code — your own
in six months, or someone else's today — the qualifiers are the first thing
to read, because they bound everything the function can do to the values
you hand it.

## Choosing a qualifier

A practical order of preference:

1. **Reach for `ref` first.** If a pulse only needs to look at a value,
   borrow it read-only. This is the most common case and the easiest to
   reason about.
2. **Use `mut_ref` when the change is the point.** Counters, accumulators
   and in-place updates read naturally as a mutable borrow, and the caller
   sees the effect without a return value to thread back.
3. **Use `own` when the callee should take over.** If the value's job is
   finished in the caller and the callee becomes its new home, say so.

Pair this with the habit from Chapter 3 — `atom` unless you mean mutation —
and most ownership questions answer themselves while you write the
signature, before the body exists.

## The checker enforces it

Since v0.1.1 the compiler checks the model, and teaches when it
objects:

```xphage
{{#include ../examples/31-ownership-move.xp}}
```

```text
42
2
2
```

`total` borrows `scores` read-only, so `scores` is still yours
afterwards. `consume` takes it with `own` — that *moves* it, and
using `scores` after the call is error **XP3001** (use of moved
value), with help text suggesting `ref`, a copy, or a fresh
value. Borrowing the same variable twice in one call where one
borrow is `mut_ref` is **XP3002**, and mutating through a
read-only `ref` parameter is **XP3003**. Scalars (`int`, `float`,
`bool`, `char`) copy and never move. Run `xphage --explain
XP3001` for the long-form explanation of any code.

## Where this is going

Today the model is `own`/`ref`/`mut_ref` qualifiers with value semantics,
bounds-checked containers, and the move/borrow checks above. The
stated direction is to deepen the guarantees behind that same simple
surface — toward Rust level or close, without letting the learning
curve climb to Rust's. The surface you are learning in this chapter
is the surface that stays; each release strengthens what stands
behind it.

## Summary

Ownership in XPhage is a conversation held in signatures: `ref` to read,
`mut_ref` to change in place, `own` to take over, and value semantics
everywhere else. With that in hand, we can build our own types — the next
chapter introduces the `forge`, XPhage's way of structuring data.
