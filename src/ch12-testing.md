# Writing Automated Tests

The official `test` package gives you a small, honest test harness:

```sh
xpm add test
```

```xphage
~link "test"

pulse main() -> int {
    shadow s = test_new("arithmetic")
    test_case(s, "addition")
    test_assert_eq_int(s, 2 + 2, 4, "two plus two")
    return test_finish(s)
}
```

`test_finish` prints a summary and returns a process exit code — green in CI, red when something breaks. Official packages ship with their own test suites run the same way.
