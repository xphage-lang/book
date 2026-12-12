# Returning closures

`make_adder` returns a closure that remembers its argument:
`make_adder(5)` is a `pulse(int) -> int` that adds five, and
`make_adder(5)(37)` calls it immediately. This is the building
block for factories, callbacks, and configuration-by-function —
a pulse that hands back behaviour instead of data.

Closures behave identically on the transpiler, XIL and LLVM
backends. The XIL native backend (*Backends and Toolchains*) supports closures
over scalar captures today and reports a hard error — naming the
construct — for the rest, rather than silently switching
backends.
