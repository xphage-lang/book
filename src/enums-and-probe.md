# Enums and Pattern Matching

An enum is a type whose value is one of a fixed set of variants — and in
XPhage, variants can carry payloads. That combination is more powerful
than it first sounds: it lets a type say "a shape is a circle with a
radius, *or* a rectangle with a width and height, *or* a dot with nothing
at all", and pattern matching with `probe` lets you handle each case with
its payload in hand.

In this chapter:

- [Defining an enum](enums-and-probe/defining-an-enum.md)
- [Matching with `probe` and `diverge`](enums-and-probe/matching-with-probe-and-diverge.md)
- [The enums you already know: `Option` and `Result`](enums-and-probe/the-enums-you-already-know-option-and-result.md)

## Summary

Enums model *or* data, variants carry payloads, and `probe`/`diverge`
handles each variant with its payload bound. `Option` and `Result` are
enums from `core`, which is why absence and failure in XPhage are values
you handle explicitly rather than surprises. Next, we zoom out from single
values to whole programs: packages, modules and the tri-modular
architecture.
