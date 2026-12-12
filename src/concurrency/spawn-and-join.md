# Spawn and join

`task_spawn(f)` takes a `pulse() -> int` closure and returns a
handle; `task_join(handle)` blocks until the task finishes and
returns the int the closure returned (return `0` for a task that
only does work). Captures behave exactly as in *Closures and Function Values* — a
snapshot taken at creation — and the runtime keeps the closure
alive until the task finishes, even if the binding it came from
dies first. A named pulse with the right shape can be spawned
directly. `task_map_int(inputs, work)` spawns one task per input
and collects the results in input order.

Join every task you spawn before `main` returns: process exit
terminates unjoined tasks mid-work, unspecifiedly. Joining the
same handle twice, or joining yourself, panics with a named
message rather than deadlocking or returning garbage.
