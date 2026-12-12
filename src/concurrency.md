# Concurrency: Tasks on OS Threads

Closures (*Closures and Function Values*) made one more thing possible: handing work
to another thread. The `task` module runs a closure on a real OS
thread — pthread on POSIX, Win32 threads on Windows:

```xphage
{{#include ../examples/32-task.xp}}
```

```text
42
11
55
4000
30
```

A task is a thread running your closure, and a blocking call —
receiving on an empty channel, reading a socket, sleeping —
blocks that task's thread and no other. That makes tasks the
right tool for CPU-parallel work and for serving several
connections at once: accept in the main task, `task_spawn` one
task per connection (or use `http_server_serve_concurrent` from
the `net` module), and each connection's blocking reads block
only its own task.

In this chapter:

- [Spawn and join](concurrency/spawn-and-join.md)
- [Sharing state](concurrency/sharing-state.md)
- [What is guaranteed, and what is not](concurrency/what-is-guaranteed-and-what-is-not.md)
- [Task utilities](concurrency/task-utilities.md)
