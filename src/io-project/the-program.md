# The program

The program parses arguments with `cli`, logs with `log`, reads
configuration with `toml`, queries JSON with `json`, inspects URLs
with `http`, rolls dice with `rand`, and asserts its own behaviour
with `test`:

```text
Assalamu alaikum, Nahid!
config: localhost:8080
json user: Ada
http 200: OK
http url host: xphage-lang.github.io
rand die: 2 2 1
rand code: SYu7MDwn
ecosystem: 4 passed, 0 failed
ALL TESTS PASSED
```

Each line is one package earning its place:

- The greeting comes from an argument parsed by `cli`, with `log`
  recording the run.
- `config: localhost:8080` is read from TOML configuration with
  `toml` — host and port as data, not hard-coded strings.
- `json user: Ada` is a path query into a JSON document with `json`,
  the same Option-returning style as *Error Handling*.
- The `http` lines decode a status code and pull the host out of a
  URL, without hand-rolled string splitting.
- `rand` rolls seeded dice and generates a short code; seeded means
  the same run is reproducible in tests.
- Finally `test` reports `4 passed, 0 failed`, so the program checks
  itself every time it runs (*Writing Automated Tests*).

That is the decentralised architecture working end to end: every
package lives in its publisher's repository, the registry holds only
the pin and checksum, and your lockfile records exactly what was
installed. *More About XPM and Spore* explains the machinery; *The Standard Library* tours the
standard library these packages build on.
