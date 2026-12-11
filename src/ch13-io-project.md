# An I/O Project: Building a Command Line Program

Concept chapters teach one idea at a time; real programs combine
them. In this chapter we build a small command-line program that uses
the full ecosystem at once — all seven official packages — and watch
XPM and Spore do their work underneath.

## Setting up the project

Now the full ecosystem in one program. Add the official packages:

```sh
xpm new demo
cd demo
xpm add cli
xpm add log
xpm add toml
xpm add json
xpm add http
xpm add rand
xpm add test
```

Each `xpm add` records the dependency in `xpm.toml`. Nothing is
copied into your project by hand: the packages stay in their
publishers' repositories, and your lockfile will pin exactly what
was installed.

## Watching XPM work

When you build or run, XPM fetches each package from the Spore
registry, verifies its checksum against the lockfile pin, and
compiles — cargo-style, with each stage announced:

```text
    Fetching from Spore registry
 Downloading json v0.1.0
   Verifying checksum for json v0.1.0
   Compiling demo v0.1.0
    Finished in 12.05s
```

That output is worth reading once, slowly:

- **Fetching** and **Downloading** mean the package source is coming
  from the publisher's own git repository, at the commit Spore pins.
- **Verifying checksum** means XPM recomputes the SHA-256 tree
  checksum and compares it with the registry entry and your
  lockfile. What you reviewed is exactly what installs.
- **Compiling** and **Finished** cover your project, and `xpm run`
  adds a `Running` line before your program's own output.

## The program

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
  the same Option-returning style as Chapter 10.
- The `http` lines decode a status code and pull the host out of a
  URL, without hand-rolled string splitting.
- `rand` rolls seeded dice and generates a short code; seeded means
  the same run is reproducible in tests.
- Finally `test` reports `4 passed, 0 failed`, so the program checks
  itself every time it runs (Chapter 12).

That is the decentralised architecture working end to end: every
package lives in its publisher's repository, the registry holds only
the pin and checksum, and your lockfile records exactly what was
installed. Chapter 14 explains the machinery; Chapter 15 tours the
standard library these packages build on.
