# Documentation with `xphage doc`

`xphage doc` turns `///` doc comments into API documentation:
one HTML page per input file, an `index.html`, and an
`index.json` describing every documented item — name, kind,
signature, file, line, page and anchor — so registries and
editors can deep-link individual items without parsing HTML.

```xphage
/// The area of a rectangle.
///
/// ```xphage
/// beam area(6, 7)
/// // expect: 42
/// ```
pulse area(width: int, height: int) -> int {
    return width * height
}
```

A fenced `xphage` block inside a doc comment is a runnable
example. With `--check-examples`, each example is compiled and
run with the documented file's declarations in scope, and
`// expect:` lines pin its expected output — a mismatch fails
the command, so documentation examples cannot silently rot.

```sh
xphage doc --out=docs-out --check-examples src/*.xh
```

The output is plain static files. A package publishes its
documentation by hosting that directory — for example on its
GitHub Pages site — and pointing its Spore registry entry's
documentation URL at it.
