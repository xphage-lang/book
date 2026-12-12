# Your first test suite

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
