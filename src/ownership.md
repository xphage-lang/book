# Understanding Ownership

Ownership is XPhage's most distinctive feature, and for many programmers it
is the hardest idea to get used to. This chapter explains the model: what
the rules are, and how to read them in a signature.

XPhage is built on **ownership without the pain**: value semantics by
default, explicit borrowing at function boundaries, and a compiler that
teaches rather than blocks — Rust-inspired safety with a medium learning
curve. The model in this chapter is the one the compiler checks today, and
it is enough to write clear, safe programs.

In this chapter:

- [Value semantics by default](ownership/value-semantics-by-default.md)
- [The three qualifiers in action](ownership/the-three-qualifiers-in-action.md)
- [Reading a signature](ownership/reading-a-signature.md)
- [Choosing a qualifier](ownership/choosing-a-qualifier.md)
- [The checker enforces it](ownership/the-checker-enforces-it.md)
- [Trust zones: capability lives in Engine](ownership/trust-zones.md)
- [Layout and check elimination](ownership/layout-and-checks.md)
- [Where this is going](ownership/where-this-is-going.md)

The whole model — all seven Lysogen phases and the v0.3.2
deepening — is collected in
[The Lysogen Memory Model](lysogen-memory-model.md) chapter.

## Summary

Ownership in XPhage is a conversation held in signatures: `ref` to read,
`mut_ref` to change in place, `own` to take over, and value semantics
everywhere else. With that in hand, we can build our own types — the next
chapter introduces the `forge`, XPhage's way of structuring data.
