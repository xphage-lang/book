# Closures and Function Values

A pulse is a value. Since v0.1.1 you can bind one to a name, pass
it to another pulse, return it, and store it — and you can write
one inline as a *closure*:

```xphage
{{#include ../examples/29-closures.xp}}
```

```text
42
20
42
11
1
2
0
14
```

## The function type: `pulse(T) -> U`

The type of a function value is written the way a pulse signature
reads: `pulse(int) -> int` is "takes an `int`, returns an `int`".
A parameter, return type, forge field, or collection element can
all carry that type:

```xphage
pulse apply(f: pulse(int) -> int, x: int) -> int { return f(x) }
```

Named pulses are values too: if `double_it` is a pulse, then
`apply(double_it, 10)` passes it directly. A closure is written
with bars around its parameters: `|x: int| x * 2` for a single
expression, or `|| -> int { ... }` for a block body. Where the
expected type is known — passing a closure to `map_ints` above —
parameter types can be left out: `|x| x * x`.

Because function values are ordinary values, higher-order helpers
are ordinary XPhage: `map_ints` in the example is not library
magic, it is a pulse taking a `pulse(int) -> int`. The same shape
works generically (`pulse map_generic<T>(v: Vec<T>, f: pulse(T)
-> T) -> Vec<T>`), closures can live in a `Vec<pulse(int) -> int>`
or a `Map<str, pulse(int) -> int>`, be a forge field or an enum
payload, be called through an index or field (`fs[1](21)`,
`ctr.bump(35)`), and sit in a pipeline (`41 |> plus1`).

## Captures are snapshots

A closure *captures* the bindings it uses from its surroundings —
by value, at the moment the closure is created. In the example,
`add_base` captures `base` when it is `10`; setting `base = 99`
afterwards does not change what `add_base(1)` returns (`11`).

If a closure mutates a captured `shadow`, that mutation persists
inside the closure across calls — the counter `inc` returns `1`,
then `2` — and copies of the closure share that state. But the
outer binding is never touched: after both calls, `c` is still
`0`. There are no dangling references and no aliasing surprises:
a closure owns its snapshot, exactly like every other value in
XPhage (Chapter 4).

## Returning closures

`make_adder` returns a closure that remembers its argument:
`make_adder(5)` is a `pulse(int) -> int` that adds five, and
`make_adder(5)(37)` calls it immediately. This is the building
block for factories, callbacks, and configuration-by-function —
a pulse that hands back behaviour instead of data.

Closures behave identically on the transpiler, XIL and LLVM
backends. The XIL native backend (Chapter 16) supports closures
over scalar captures today and reports a hard error — naming the
construct — for the rest, rather than silently switching
backends.
