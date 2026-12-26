# Processes

The `process` module runs other programs from an argument vector —
the way a compiler driver invokes its linker, or a build tool invokes
a compiler. It is the argv counterpart of the shell-string pulses in
[Operating system](operating-system.md): `os_exec` and `os_capture`
take one shell line, which means every argument must be quoted by
hand and a path containing a space or a quote is an injection bug
waiting to happen. Here there is no shell at any point, arguments
reach the program exactly as written, stdin can be fed, and stdout
and stderr are captured separately. Failures use the same
`Result<_, IoError>` as [Files and I/O](files-and-i-o.md).

> **Platform:** `process` is implemented on POSIX systems (Linux,
> macOS, the BSDs, Android) through `fork`/`execvp`. On Windows and
> WASI every spawn returns `Err` with kind `other`, naming the
> platform, rather than pretending to work; `os_exec` and
> `os_capture` remain the shell-string form there. Signal numbers
> and the negative exit-code convention below are POSIX concepts.

```xphage
{{#include ../../examples/67-process.xp}}
```

```text
printf: code 0, out [hello a b!], err [], timed out false
cat: code 0, out [line1
line2], err [], timed out false
streams: code 3, out [out], err [err], timed out false
missing: could not spawn (not_found)
timeout: code -9, out [started], err [], timed out true
still running
signal sent: true
waited: code -15
```

## Running a program to completion

`proc_run(argv)` spawns `argv[0]` with `argv` as its argument
vector, captures everything it writes, waits for it, and answers a
`ProcResult` forge: `code`, `stdout`, `stderr` and `timed_out`.
A name without a `/` is searched on `PATH`; a name with a `/` is
used as given. (To run a shell line on purpose, spawn
`["sh", "-c", line]` yourself, or use `os_exec`.)

The distinction that matters is *ran* versus *could not start*. A
program that ran and exited non-zero is `Ok` with that code, and a
program killed by signal *N* is `Ok` with code `-N`. Only a program
that could not be spawned at all is `Err` — a missing program is
`Err(not_found)` reported at spawn time, never a fake exit code of
127 that you cannot tell apart from a real one. An empty `argv` or
an empty program name is `Err(invalid_input)`.

Three variants cover the common shapes: `proc_run_stdin(argv, data)`
feeds `data` to the child's stdin and then closes it,
`proc_run_in(argv, data, cwd)` also chooses the working directory
(a missing directory is `Err(not_found)`, like a missing program),
and `proc_run_timeout(argv, data, timeout_ms)` adds a deadline.
`proc_run_full(argv, data, cwd, timeout_ms)` is the general form
the others are built on; an empty `cwd` keeps the current directory
and a non-positive timeout means no deadline.

Captured output is exact and binary-safe: nothing is stripped, and
embedded NUL bytes survive in both directions. Feeding stdin and
draining stdout and stderr happen concurrently, so a child that
fills its stdout pipe while still reading stdin cannot deadlock
the parent, however large the input or output.

## Timeouts

When a `proc_run_timeout` deadline passes, the child is killed with
`SIGKILL` and the result is still `Ok`: `timed_out` is `true`, the
code is `-9`, and `stdout`/`stderr` hold whatever partial output
was captured before the kill. A child that finishes in time simply
reports `timed_out` as `false`. The deadline is a wall the child
cannot outlive, not a request it can ignore — if you want to ask
politely first, spawn the child yourself and use `proc_kill` with
`PROC_SIG_TERM`, as below.

## Spawning and supervising a child

`proc_spawn(argv)` (or `proc_spawn_in(argv, cwd)`) starts the
program and answers a `Child` handle while it is still running;
`proc_pid(child)` is its operating-system process id. From there:

- `proc_communicate(child, data)` feeds stdin, captures stdout and
  stderr exactly, and waits — the same `ProcResult` as `proc_run`.
  `proc_communicate_timeout(child, data, timeout_ms)` adds the
  deadline behaviour described above.
- `proc_wait(child)` waits and answers just the exit code (or
  `-N`), discarding output; stdin is closed immediately and the
  output pipes are drained, so a chatty child cannot block on a
  full pipe.
- `proc_try_wait(child)` polls without blocking: `None` while the
  child is running, `Some(code)` once it has exited. The status is
  cached, so `proc_wait` afterwards returns the same code, and
  `proc_communicate` after a successful poll still captures the
  output. Polling does not drain the pipes, though: a child writing
  more than a pipe buffer (about 64 KiB) blocks until somebody
  communicates, so poll-and-kill supervision suits children whose
  output is small or irrelevant — use `proc_run_timeout` when the
  output matters.
- `proc_kill(child, signal)` sends a POSIX signal. The common four
  are named `PROC_SIG_HUP`, `PROC_SIG_INT`, `PROC_SIG_KILL` and
  `PROC_SIG_TERM`; raw numbers from 1 to 64 are accepted and
  anything else is `Err(invalid_input)`. The answer is `Ok(true)`
  when the signal was sent and `Ok(false)` when the child had
  already exited and there was nothing to signal, so killing is
  safe to repeat. The child still has to be waited on afterwards.

A `Child` must be finished with `proc_communicate` or `proc_wait`
exactly once; both consume the handle, and using a consumed handle
panics by name rather than silently acting on whatever process
reused the slot. Dropping a `Child` without waiting leaks the
handle slot and leaves a zombie when the child exits — there is
deliberately no pulse that would silently abandon a running child.

## Environment and working directory

The child inherits this process's environment and, unless the
`*_in` form gives a working directory, its current directory. To
pass a variable on, set it with `os_env_set` before spawning
([Operating system](operating-system.md)); there is no per-child
environment map yet, so a variable set for one child is visible to
every child spawned afterwards until it is removed with
`os_env_remove`.

## Reference

| Group | Pulses |
|---|---|
| Run to completion | `proc_run`, `proc_run_stdin`, `proc_run_in`, `proc_run_timeout`, `proc_run_full` |
| Spawn and supervise | `proc_spawn`, `proc_spawn_in`, `proc_pid`, `proc_communicate`, `proc_communicate_timeout`, `proc_wait`, `proc_try_wait`, `proc_kill` |
| Types | `ProcResult` (`code`, `stdout`, `stderr`, `timed_out`), `Child` (`handle`, `pid`) |
| Signals | `PROC_SIG_HUP`, `PROC_SIG_INT`, `PROC_SIG_KILL`, `PROC_SIG_TERM` |
