# Concurrency: Tasks on OS Threads

Closures (Chapter 18) made one more thing possible: handing work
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

This is **threads, not async/await**. There is no event loop, no
futures and no cancellation: a task is a thread running your
closure, and a blocking call — receiving on an empty channel,
reading a socket, sleeping — blocks that task's thread and no
other. That makes tasks the right tool for CPU-parallel work and
for serving several blocking connections at once: accept in the
main task, `task_spawn` one task per connection, and each
connection's blocking reads block only its own task.

## Spawn and join

`task_spawn(f)` takes a `pulse() -> int` closure and returns a
handle; `task_join(handle)` blocks until the task finishes and
returns the int the closure returned (return `0` for a task that
only does work). Captures behave exactly as in Chapter 18 — a
snapshot taken at creation — and the runtime keeps the closure
alive until the task finishes, even if the binding it came from
dies first. A named pulse with the right shape can be spawned
directly. `task_map_int(inputs, work)` spawns one task per input
and collects the results in input order.

Join every task you spawn before `main` returns: process exit
terminates unjoined tasks mid-work, unspecifiedly. Joining the
same handle twice, or joining yourself, panics with a named
message rather than deadlocking or returning garbage.

## Sharing state

Three honest ways, all carrying `int` (send an index or handle
for anything larger, or capture it in the spawn closure):

- **Channels** — `task_channel(capacity)` is a bounded queue.
  `task_send` blocks while it is full (that backpressure is a
  feature: a fast producer cannot outrun a slow consumer without
  bound), `task_recv` blocks while it is empty and returns
  `Option<int>`. `task_close` means no more sends: receivers
  drain what is left, then get `Option.None`; sending after
  close panics. `task_recv_or(channel, fallback)` is the same
  receive with a fallback value instead of `Option`.
- **Atomics** — `task_atomic(initial)` is one int with atomic
  `task_atomic_get` / `set` / `add` (returns the new value) /
  `swap` (returns the old) / `cas`. The counter in the example
  is exact under contention: no lost updates.
- **Mutexes** — `task_with_lock(m, || -> int { ... })` runs the
  closure holding the lock and returns its result, so the unlock
  cannot be forgotten. Mutexes are not recursive; locking again
  from inside panics instead of deadlocking.

Handles are generation-checked in the runtime, so using a freed
channel, atomic or mutex — or a stale task handle — panics by
name instead of silently aliasing a new object.

## What is guaranteed, and what is not

The runtime guarantees that ordinary code is safe to run in
parallel: string and closure-environment reference counts are
atomic, the io/os/net/crypt result slots are per-task, and
OpenSSL loading is once-only — so tasks can hash, read files and
use sockets concurrently without corrupting each other. Give
each task its own socket; sharing one socket between tasks
interleaves unspecifiedly.

What is *not* synchronized is your own shared mutable state: a
captured `shadow` mutated from two tasks, or a mutable top-level
`shadow` global touched concurrently, is a data race. Guard it
with a mutex, an atomic or a channel — that is what they are for.

A panic in any task exits the whole process with status 101;
there is no per-task unwinding. Return an error code as the join
result, or send one on a channel.

## The honest limits

- No async/await scheduler, futures, cancellation, structured
  concurrency or async I/O — blocking calls block their task.
- Channels and atomics carry `int` only in this version.
- `task_current_id()` is `0` for the main task and unique per
  spawned task; `task_yield()` hints the scheduler; sleeping is
  `os_sleep` from the `os` module and blocks only the caller.
- The scalar surface (spawn/join/channel/atomic/mutex) also runs
  on the xil-native backend; `task_recv`'s `Option` and
  `task_map_int`'s `Vec` need the transpiler, XIL or LLVM
  backend, and xil-native says so with a hard error naming the
  construct.
