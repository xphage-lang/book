# An I/O Project: Building a Command Line Program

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

XPM fetches each package from the Spore registry, verifies its checksum against the lockfile pin, and compiles:

```text
    Fetching from Spore registry
 Downloading json v0.1.0
   Verifying checksum for json v0.1.0
   Compiling demo v0.1.0
    Finished in 12.05s
```

The program parses arguments with `cli`, logs with `log`, reads configuration with `toml`, queries JSON with `json`, inspects URLs with `http`, rolls dice with `rand`, and asserts its own behaviour with `test`:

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

That is the decentralised architecture working end to end: every package lives in its publisher's repository, the registry holds only the pin and checksum, and your lockfile records exactly what was installed.
