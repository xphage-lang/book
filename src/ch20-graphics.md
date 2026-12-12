# Graphics: Windows and Drawing with `gfx`

The `gfx` module opens a window and draws in it. Underneath is
SDL2 — the same library many games use — plus OpenGL for basic
3D, and both are loaded **at runtime**: your program builds and
starts anywhere, and on a machine without SDL2, `gfx_available()`
is false and `gfx_last_error()` tells you what to install instead
of the program dying in the dynamic loader.

```xphage
{{#include ../examples/33-gfx.xp}}
```

```text
true
true
```

The example sets SDL's *dummy* video driver, so it runs with no
display at all — that is also how the golden test suite verifies
drawing, by reading pixels back with `gfx_read_pixel` and
checking them exactly. Remove the `os_env_set` line and the same
code opens a real window. A frame loop looks like this:

```xphage
if gfx_open("hello", 640, 480) {
    while gfx_poll() {
        gfx_clear(gfx_color(20, 20, 40, 255))
        gfx_rect(100, 100, 200, 120, gfx_color(255, 80, 80, 255))
        gfx_circle(400, 200, 60, gfx_color(80, 200, 255, 255))
        if gfx_key_down(gfx_key_space) {
            gfx_rect(0, 0, 640, 20, gfx_white)
        }
        gfx_present()
        gfx_delay(16)
    }
    gfx_close()
}
```

`gfx_poll` pumps events and returns false when the window is
closed or Escape is pressed. Colors are packed ints
(`0xRRGGBBAA`): `gfx_color(r, g, b, a)` builds one,
`gfx_color_r/g/b/a` unpack, and `gfx_red`, `gfx_white` and
friends are ready-made. The 2D surface is `gfx_clear`,
`gfx_rect`, `gfx_line`, `gfx_point`, `gfx_circle` and
`gfx_present`, with `gfx_mouse_x/y/down` and `gfx_key_down`
(SDL scancodes; `gfx_key_space`, `gfx_key_arrow_left`,
`gfx_key_w` … are named) for input, and `gfx_ticks`/`gfx_delay`
for frame timing.

## Basic 3D

`gfx_open_3d` opens the window with an OpenGL context.
`gfx_3d_clear`, then three `gfx_3d_vertex(x, y, z, color)` calls
per triangle, then `gfx_3d_present` draws colored triangles in
normalized device coordinates (x/y in -1..1, origin at the
centre, y up):

```xphage
if gfx_open_3d("triangle", 640, 480) {
    while gfx_poll() {
        gfx_3d_clear(gfx_color(0, 0, 64, 255))
        gfx_3d_vertex(-0.5, -0.5, 0.0, gfx_red)
        gfx_3d_vertex(0.5, -0.5, 0.0, gfx_green)
        gfx_3d_vertex(0.0, 0.5, 0.0, gfx_blue)
        gfx_3d_present()
        gfx_delay(16)
    }
    gfx_close()
}
```

For wireframe-style 3D over the 2D renderer,
`gfx_project_x`/`gfx_project_y` do simple perspective projection
in plain XPhage — project your vertices, connect them with
`gfx_line`.

## The honest limits

This is a basic drawing binding, not a game engine and not
Fusion UI (the `.xui` GPU framework is still roadmap). One window
at a time, called from the main task (SDL's requirement). No text
rendering, image loading or audio yet; the 3D side has no
matrices, camera, shaders or textures — immediate-mode colored
triangles only. Installing SDL2: `libsdl2-2.0-0` on
Debian/Ubuntu, `brew install sdl2` on macOS, `SDL2.dll` next to
the program on Windows.
