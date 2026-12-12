# Reading a signature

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
