# Writing Automated Tests

A program you have run once is a program that worked once. Tests turn
"it worked on my machine just now" into a check you can repeat after
every change — and in XPhage the harness is an official package, so
it installs and versions like any other dependency.

## Adding the `test` package

The official `test` package gives you a small, honest test harness:

```sh
xpm add test
```

XPM fetches it from the Spore registry, verifies its checksum
against the lockfile pin, and records the exact commit in
`xpm.lock` (Chapter 14). From then on, `~link "test"` makes the
harness available to your program.

## Your first test suite

A suite is a value you create, add cases to, and finish:

```xphage
~link "test"

pulse main() -> int {
    shadow s = test_new("arithmetic")
    test_case(s, "addition")
    test_assert_eq_int(s, 2 + 2, 4, "two plus two")
    return test_finish(s)
}
```

Read it top to bottom:

- `test_new("arithmetic")` creates a named suite. The binding is a
  `shadow` because each case and assertion records into it.
- `test_case(s, "addition")` starts a named case, so failures point
  at the behaviour that broke rather than at a line number alone.
- `test_assert_eq_int(s, 2 + 2, 4, "two plus two")` asserts that the
  actual value equals the expected one, with a message explaining
  the intent.
- `test_finish(s)` prints a summary and returns a process exit
  code — and because `main` returns `int`, that code becomes the
  program's exit status.

That last point is what makes the harness CI-friendly: green in CI,
red when something breaks, with no extra tooling. A failing assertion
makes the run exit non-zero, and any CI system already knows what to
do with that.

## Testing like the ecosystem does

Official packages ship with their own test suites run the same way,
and Chapter 13's command-line project asserts its own behaviour with
`test` before printing its final line. Follow the same pattern in
your projects:

- Name suites after the area under test and cases after the
  behaviour, so a failure reads like a sentence.
- Assert on values your pulses return. Pure pulses — inputs in,
  `Option` or `Result` out — are the easiest to test, which is one
  more reason XPhage pushes errors into return types (Chapter 10).
- Seed randomness explicitly when a test depends on it. The `math`
  module's `Rng` and the official `rand` package are seeded, so the
  same seed always produces the same sequence and tests stay
  reproducible (Chapter 15).
- Run the suite through XPM (`xpm run`) so the exact pinned
  dependencies in your lockfile are what gets tested.

Start with one assertion for the behaviour you just wrote, and let
the suite grow with the program. Small, honest, and always runnable
beats a grand test plan that never gets written.
