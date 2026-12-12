# Sharing state

Three ways, all carrying `int` (send an index or handle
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
