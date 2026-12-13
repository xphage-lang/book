# Core

The `core` module is the vocabulary the rest of the library speaks:
`Option<T>` for absence, `Result<T, E>` for failure, `Ordering` for
comparisons, the `Default`/`Clone`/`Display`/`Debug` nexuses,
checked numeric helpers and `fmt_*` formatting. *Error Handling*
introduced the ideas; this section is the reference for the pulses
that work with them.

## Working with `Option` and `Result`

Alongside `probe`, combinator pulses transform values in place in
the chain. `option_map` applies a pulse inside a `Some`,
`option_and_then` chains a pulse that itself returns an `Option`,
`option_filter` keeps a value only when a predicate accepts it,
`option_or_else` supplies a fallback computation, and
`option_flatten` collapses a nested `Option`. The `Result` family
mirrors it: `result_map` transforms the success value,
`result_map_err` transforms the error, `result_and_then` chains a
fallible step, and `result_or_else` recovers from an error. When a
closure changes the element type, annotate its return type and give
the binding a type, exactly as with the collection helpers.

For the ends of a chain, `option_unwrap_or` and `result_unwrap_or`
supply a fallback value, `option_expect` and `result_expect` stop
the program with your message when the value is absent, and
`option_ok_or`, `result_to_option` and `result_err_to_option`
convert between the two types. `option_is_some`, `option_is_none`,
`result_is_ok` and `result_is_err` are the boolean tests, and
`option_some` wraps a value.

## Ordering

Comparisons return an `Ordering` — less, equal or greater — rather
than a bare boolean, so one comparison drives sorting, searching and
branching alike. `cmp_int`, `cmp_float` and `cmp_str` compare the
built-in types, `partial_cmp_float` answers `None` when a NaN makes
the question meaningless, and `ordering_is_less`,
`ordering_is_equal`, `ordering_is_greater`, `ordering_reverse` and
`fmt_ordering` work with the result. `min_int`, `max_int`,
`clamp_int` and their float and string counterparts pick extremes,
and `min_of`/`max_of` do the same for any type implementing the
`Cmp` nexus.

## Checked arithmetic

Plain integer arithmetic wraps silently at the edges of `int`, as in
most systems languages. When overflow would be a bug rather than a
choice, the `checked_*` pulses answer `Option<int>` instead:
`checked_add_int`, `checked_sub_int`, `checked_mul_int`,
`checked_div_int`, `checked_neg_int`, `checked_abs_int` and
`checked_pow_int` return `None` exactly when the true answer does
not fit — including division by zero. `abs_int`, `abs_float`,
`sign_int` and `pow_int` are the unchecked everyday forms.

## Formatting and the nexuses

`fmt_int`, `fmt_float`, `fmt_bool`, `fmt_char` and `fmt_str` render
values as text, `fmt_debug_str` renders a quoted string, and
`fmt_of`/`debug_of` render any value whose type implements the
`Display` or `Debug` nexus. `default_of` asks a `Default` type for
its default value and `clone_of` duplicates a `Clone` value —
generic pulses that let library code work over your types as readily
as over the built-in ones.

```xphage
{{#include ../../examples/50-core.xp}}
```

```text
mapped 42
chained 22
labelled n=7
cmp_int(2, 3) is less? true
ordering text: Less
checked_add_int reported overflow
checked_div_int reported division by zero
pow_int(2, 10) = 1024, clamp 10
```

Two more modules have chapters of their own: `task` (OS-thread
concurrency and Echoes — *Concurrency*) and `gfx` (windows, drawing
and Vulkan — *Graphics*).

## Reference

| Group | Pulses |
|---|---|
| Option | `option_some`, `option_is_some`, `option_is_none`, `option_unwrap`, `option_unwrap_or`, `option_expect`, `option_ok_or`, `option_map`, `option_and_then`, `option_filter`, `option_or_else`, `option_flatten` |
| Result | `result_is_ok`, `result_is_err`, `result_unwrap`, `result_unwrap_or`, `result_expect`, `result_to_option`, `result_err_to_option`, `result_map`, `result_map_err`, `result_and_then`, `result_or_else` |
| Ordering | `cmp_int`, `cmp_float`, `partial_cmp_float`, `cmp_str`, `ordering_is_less`, `ordering_is_equal`, `ordering_is_greater`, `ordering_reverse`, `fmt_ordering`, `min_int`, `max_int`, `clamp_int`, `min_float`, `max_float`, `clamp_float`, `min_str`, `max_str`, `min_of`, `max_of` |
| Checked arithmetic | `checked_add_int`, `checked_sub_int`, `checked_mul_int`, `checked_div_int`, `checked_neg_int`, `checked_abs_int`, `checked_pow_int`, `abs_int`, `abs_float`, `sign_int`, `pow_int` |
| Formatting and nexuses | `fmt_int`, `fmt_float`, `fmt_bool`, `fmt_char`, `fmt_str`, `fmt_debug_str`, `fmt_of`, `debug_of`, `default_of`, `clone_of` |
