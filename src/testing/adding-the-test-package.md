# Adding the `test` package

The official `test` package gives you a small, honest test harness:

```sh
xpm add test
```

XPM fetches it from the Spore registry, verifies its checksum
against the lockfile pin, and records the exact commit in
`xpm.lock` (*More About XPM and Spore*). From then on, `~link "test"` makes the
harness available to your program.
