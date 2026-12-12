# Collection helpers

Beyond the built-in collections (*Common Collections*), the `collections`
module adds sorting and set algebra:

```xphage
{{#include ../../examples/26-collections-helpers.xp}}
```

Closures are values (*Closures and Function Values*), so the higher-order helpers are
ordinary pulses: `vec_map`, `vec_filter`, `vec_fold`, `vec_sort_by`,
`vec_partition`, `vec_zip` and friends in `collections`, and
`option_map`/`option_and_then`/`result_map`/`result_and_then` in
`core`. When a closure changes the element type, annotate its return
type and give the binding a type:

```xphage
atom labels: Vec<str> = vec_map(scores, |x: int| -> str { return f"{x} pts" })
```
