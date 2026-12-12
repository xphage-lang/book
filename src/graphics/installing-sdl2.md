# Installing SDL2

Graphics calls run on the main task, one window at a time —
SDL's own model. Install SDL2 with `libsdl2-2.0-0` on
Debian/Ubuntu, `brew install sdl2` on macOS, or place
`SDL2.dll` next to the program on Windows; `gfx_available()` and
`gfx_last_error()` tell you at runtime whether it was found.
