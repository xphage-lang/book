# Testing like the ecosystem does

Official packages ship with their own test suites run the same way,
and *An I/O Project*'s command-line project asserts its own behaviour with
`test` before printing its final line. Follow the same pattern in
your projects:

- Name suites after the area under test and cases after the
  behaviour, so a failure reads like a sentence.
- Assert on values your pulses return. Pure pulses — inputs in,
  `Option` or `Result` out — are the easiest to test, which is one
  more reason XPhage pushes errors into return types (*Error Handling*).
- Seed randomness explicitly when a test depends on it. The `math`
  module's `Rng` and the official `rand` package are seeded, so the
  same seed always produces the same sequence and tests stay
  reproducible (*The Standard Library*).
- Run the suite through XPM (`xpm run`) so the exact pinned
  dependencies in your lockfile are what gets tested.

Start with one assertion for the behaviour you just wrote, and let
the suite grow with the program. Small, honest, and always runnable
beats a grand test plan that never gets written.
