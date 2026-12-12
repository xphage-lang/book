# Basic 3D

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
