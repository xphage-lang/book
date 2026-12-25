# Collection helpers

*Common Collections* introduced `Vec<T>`, `Map<K, V>` and `Set<T>`.
The `collections` module adds the operations you reach for once the
data is in them: transforming, filtering, folding, sorting, grouping
and set algebra. Closures are values (*Closures and Function
Values*), so the higher-order helpers are ordinary generic pulses
that take a pulse as an argument.

```xphage
{{#include ../../examples/26-collections-helpers.xp}}
```

## Transforming a `Vec`

`vec_map` applies a pulse to every element, `vec_filter` keeps the
elements a predicate accepts, and `vec_fold` reduces a list to one
value from a starting accumulator; `vec_reduce` is the fold that
starts from the first element and answers `None` for an empty list.
`vec_flat_map` maps each element to a list and concatenates the
results, `vec_flatten` concatenates a list of lists, and
`vec_partition` splits a list into the elements a predicate accepts
and the rest, as a pair. When a closure changes the element type,
annotate its return type and give the binding a type:

```xphage
atom labels: Vec<str> = vec_map(scores, |x: int| -> str { return f"{x} pts" })
```

## Asking questions

`vec_contains`, `vec_index_of` and `vec_count` search by value;
`vec_any`, `vec_all`, `vec_find` and `vec_position` search by
predicate; `vec_binary_search` searches a sorted list in logarithmic
time and returns the index as an `Option`. `vec_min_int`,
`vec_max_int`, `vec_sum_int`, `vec_sum_float` and
`vec_product_int` summarise numbers, and `vec_min_by`/`vec_max_by`
pick an extreme by your own comparison pulse.

## Reshaping

`vec_sorted` and `vec_sorted_desc` order a list, `vec_sort_by` orders
it by a comparison pulse, and `vec_reversed` flips it. `vec_take`,
`vec_drop`, `vec_take_while` and `vec_drop_while` cut from either
end; `vec_chunk` groups into fixed-size pieces; `vec_zip` pairs two
lists element by element; `vec_enumerate` pairs each element with its
index. `vec_dedup` removes consecutive duplicates, `vec_unique`
removes duplicates anywhere, `freq_of` counts occurrences into a
`Map<T, int>`, and `group_pairs` groups values under their keys.

## Maps and sets

The `map_*` pulses give `Map` a functional surface alongside its
methods: `map_get` and `map_get_or` read with an `Option` or a
fallback, `map_put` and `map_remove` update and report the previous
value, `map_keys`, `map_values` and `map_keys_sorted` list the
contents, `map_merge_into` folds one map into another, and
`map_map_values` transforms every value. For sets, `set_union`,
`set_intersect` and `set_diff` are the algebra, `set_is_subset` and
`set_equals` compare, `set_from_vec` builds a set from a list, and
`set_to_sorted_vec` lists one in order.

```xphage
{{#include ../../examples/44-collections-more.xp}}
```

```text
95 appears 2 times
first label 95 pts
best 100, worst 80
passing 3, rest 1
unique scores 3
95 found at sorted index 1
union size 3, cli only in a? true
doubled age 60
```

### Entry and iteration

Counting and grouping want look-up-and-update in one step.
`map_update_or_insert(m, k, 1, |n| n + 1)` is the occurrence
counter: it stores `1` for a new key and increments an existing
one, returning the stored value either way. Its parts are available
separately — `map_get_or_insert` (insert a fallback only when
absent), `map_get_or_insert_with` (compute the fallback only on a
miss), and `map_update` (transform when present, `None` and no
insert when absent). `map_entries` lists every `(key, value)` pair
as a `Vec` in insertion order, ready to iterate, sort or render;
`map_each` and `set_each` call a pulse per entry for side effects
such as printing — closures capture by snapshot, so accumulate a
result by iterating `map_entries` instead.

The same combinator style applies to `Option` and `Result` in the
`core` module — `option_map`, `option_and_then`, `result_map` and
friends ([Core](core.md)).

## Reference

| Group | Pulses |
|---|---|
| Transform | `vec_map`, `vec_filter`, `vec_fold`, `vec_reduce`, `vec_flat_map`, `vec_flatten`, `vec_partition` |
| Query | `vec_contains`, `vec_index_of`, `vec_count`, `vec_any`, `vec_all`, `vec_find`, `vec_position`, `vec_binary_search`, `vec_min_int`, `vec_max_int`, `vec_min_by`, `vec_max_by`, `vec_sum_int`, `vec_sum_float`, `vec_product_int` |
| Reshape | `vec_sorted`, `vec_sorted_desc`, `vec_sort_by`, `vec_reversed`, `vec_take`, `vec_drop`, `vec_take_while`, `vec_drop_while`, `vec_chunk`, `vec_zip`, `vec_enumerate`, `vec_dedup`, `vec_unique`, `freq_of`, `group_pairs` |
| Maps | `map_get`, `map_get_or`, `map_put`, `map_remove`, `map_has`, `map_len`, `map_is_empty`, `map_clear`, `map_keys`, `map_values`, `map_keys_sorted`, `map_merge_into`, `map_map_values`, `map_entries`, `map_get_or_insert`, `map_get_or_insert_with`, `map_update`, `map_update_or_insert`, `map_each` |
| Sets | `set_has`, `set_put`, `set_discard`, `set_len`, `set_is_empty`, `set_clear`, `set_from_vec`, `set_union`, `set_intersect`, `set_diff`, `set_is_subset`, `set_equals`, `set_to_sorted_vec`, `set_each` |
