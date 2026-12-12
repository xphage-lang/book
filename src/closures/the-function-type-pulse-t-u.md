# The function type: `pulse(T) -> U`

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
