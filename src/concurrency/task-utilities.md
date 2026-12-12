# Task utilities

- `task_current_id()` is `0` for the main task and unique per
  spawned task; `task_yield()` hints the scheduler; sleeping is
  `os_sleep` from the `os` module and blocks only the caller.
- The scalar surface (spawn/join/channel/atomic/mutex) runs on
  every backend, including xil-native; `task_recv`'s `Option`
  and `task_map_int`'s `Vec` run on the transpiler, XIL and LLVM
  backends.
