# Vulkan

`gfx_vk_*` talks to Vulkan through the loader loaded at runtime
(`libvulkan.so.1`, `vulkan-1.dll`, MoltenVK on macOS) — again no
link-time dependency. If the loader or a driver/ICD is missing,
`gfx_vk_init()` returns `false` and `gfx_vk_last_error()` says
what is missing. The current subset is enumeration plus compute:

```xphage
~link "gfx"
pulse main() {
    if gfx_vk_init() {
        beam gfx_vk_device_count()
        beam gfx_vk_device_name(0)
        shadow buf = gfx_vk_buffer_new(100)
        shadow i = 0
        while i < 100 { gfx_vk_buffer_set(buf, i, i + 1) i += 1 }
        gfx_vk_compute_mul(buf, 3)
        beam gfx_vk_buffer_get(buf, 99)
        gfx_vk_buffer_free(buf)
        gfx_vk_shutdown()
    } else {
        beam gfx_vk_last_error()
    }
}
```

`gfx_vk_compute_mul` multiplies every element of the buffer
on-device with an embedded SPIR-V compute shader (software Vulkan
such as lavapipe or SwiftShader counts — no GPU required to try
it).
