# Setting up the project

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
