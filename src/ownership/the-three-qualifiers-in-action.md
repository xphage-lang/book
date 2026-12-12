# The three qualifiers in action

```xphage
{{#include ../../examples/19-ownership-ref.xp}}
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
