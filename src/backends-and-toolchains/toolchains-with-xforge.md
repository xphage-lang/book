# Toolchains with xforge

**xforge** manages toolchains rustup-style — install, update,
switch and diagnose, without hand-managing paths:

```sh
xforge install        # latest compiler + XPM
xforge update         # refresh both
xforge list           # installed toolchains
xforge use <version>  # switch
xforge doctor         # check your setup
```

`xforge install` installs the compiler plus XPM as a component, and
`xforge update` refreshes both, so the toolchain moves as one unit.
`xforge doctor` checks your setup when something feels off, and
`eval "$(xforge env)"` puts the active toolchain on your `PATH`
(*Getting Started*).

Pin a toolchain per project with a `.xphage-version` file and every
contributor builds with the same compiler — the per-project pin
wins over your personal default, exactly as a lockfile pins
dependencies (*More About XPM and Spore*). Between xforge for the compiler, XPM for
packages and Spore for the registry, every moving part of a build
is pinned, verifiable and reproducible.
