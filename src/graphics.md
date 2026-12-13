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

## Text, images and audio

`gfx_text(x, y, text, color, scale)` draws text in a built-in
6×9 bitmap font at integer scales — ASCII printable characters,
measured with `gfx_text_width` and `gfx_text_height`. It needs
no font files and works headless, which makes it the right tool
for HUDs, scores and debug overlays:

```xphage
{{#include ../examples/53-gfx-text.xp}}
```

```text
82
18
true
```

Images load from uncompressed 24/32-bit BMP files:
`gfx_image_load_bmp` returns a handle, `gfx_image_width` and
`gfx_image_height` report its size, `gfx_image_draw` blits it at
a position, and `gfx_image_free` releases it. Audio plays PCM
8/16-bit WAV through SDL's audio queue: `gfx_audio_load_wav`,
`gfx_audio_play`, `gfx_audio_playing`, `gfx_audio_stop` and
`gfx_audio_free`. A handle of `0` means the load failed, with
`gfx_last_error()` naming why.

In this chapter:

- [Basic 3D](graphics/basic-3d.md)
- [Installing SDL2](graphics/installing-sdl2.md)
- [Vulkan](graphics/vulkan.md)
