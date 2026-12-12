# The XPhage Programming Language — Official Book

The official book for [XPhage](https://github.com/xphage-lang/XPhage), built with [mdBook](https://rust-lang.github.io/mdBook/) and published at https://xphage-lang.github.io/book

This book always tracks the **latest compiler**. Every program lives in `examples/` and is compiled and run against the current compiler — what you read is what runs.

## Build locally

```sh
mdbook serve   # live preview
mdbook build   # static site in book/
```

## Test the examples

```sh
XPHAGE_HOME=/path/to/XPhage ./scripts/test-examples.sh
```

## Contributing

The book is organised in parts, with chapters divided into topic
sub-chapters (see `src/SUMMARY.md`). Book updates land with the compiler
change they describe. New language features get a chapter update and a
tested example in the same change.
