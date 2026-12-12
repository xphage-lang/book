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

In this chapter:

- [Basic 3D](graphics/basic-3d.md)
- [Installing SDL2](graphics/installing-sdl2.md)
- [Vulkan](graphics/vulkan.md)
