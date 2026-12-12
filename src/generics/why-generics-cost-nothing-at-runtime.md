# Why generics cost nothing at runtime

A generic pulse is specialised for the concrete types it is used
with, so there is no boxing, no dynamic dispatch and no runtime type
checking to pay for. `identity(42)` compiles to code that moves an
`int`; `identity("xphage")` compiles to code that moves a `str`. You
get abstraction at the source level and direct, native code in the
binary — the performance promise from the Introduction, applied to
your own abstractions.

Reach for a generic when the logic is identical and only the type
changes. If the logic differs per type, that is what nexuses are for;
generics plus bounds combine the two.
