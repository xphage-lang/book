# Watching XPM work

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
