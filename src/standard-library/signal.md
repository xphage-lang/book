# Signals: hearing Ctrl-C without a handler

A long-running program — a server, a build tool, a package manager
mid-download — must be able to hear Ctrl-C (`SIGINT`) or a service
manager's stop request (`SIGTERM`) and shut down cleanly: flush,
remove the lock file, exit with a chosen code. The obvious design, a
handler function the operating system calls when the signal arrives,
is a trap. A signal can interrupt the program anywhere — inside an
allocation, inside output, halfway through updating a data structure —
and almost nothing is safe to run in that context. XPhage therefore
has no handler callbacks at all.

Instead, the `signal` module turns signals into counters the program
*polls*. `signal_watch(sig)` installs a tiny runtime handler whose
whole job is to bump a counter; no XPhage code runs in handler
context. The program checks the counter at points it chooses, where
its own state is consistent, and does the real work there.

```xphage
{{#include ../../examples/70-signal.xp}}
```

```text
watching SIGINT and SIGTERM
shutdown requested: false
arrived within 2s: true
shutting down cleanly on SIGTERM
shutdown requested: false
```

## The shutdown pair

Most programs want exactly two signals: `SIGINT` (the human at the
keyboard) and `SIGTERM` (the service manager). `signal_watch_shutdown`
watches both, `signal_shutdown_requested` answers for the pair, and
`signal_take_shutdown` reports which one arrived — `SIGINT` wins when
both are pending — clearing both counts. The shape of a daemon loop
is: do a slice of work, check `signal_shutdown_requested`, repeat;
when it turns true, clean up and exit. Watching a signal means it no
longer kills the program, so a program that watches and then never
checks has made Ctrl-C appear broken. That responsibility moves to
the program the moment it watches, which is why watching is explicit.

## Watching, polling, taking

`signal_watch(sig)` starts counting arrivals instead of taking the
default action; it is idempotent, and arrivals already counted stay
counted. `signal_pending(sig)` asks whether any arrived since the
last take, `signal_count(sig)` how many deliveries were counted, and
`signal_take(sig)` returns that count and clears it.
`signal_clear(sig)` forgets arrivals without reading them.
`signal_wait_timeout(sig, ms)` poll-sleeps until the signal is
pending (`true`, count not cleared) or a monotonic deadline passes
(`false`) — the ready-made wait for an idle loop; `ms <= 0` checks
once.

The other two dispositions are `signal_ignore(sig)`, which discards
the signal on arrival, and `signal_default(sig)`, which restores the
operating system's default action and clears the count, so a later
watch starts from zero. After `signal_default(SIGNAL_INT)`, Ctrl-C
kills the program again. `signal_raise(sig)` sends the signal to the
current process: watched, it bumps the counter; ignored, nothing
happens; at the default disposition, the default action happens —
raising `SIGTERM` unwatched terminates the program, which is the
point of raise.

## Names and ids

Signals are named by twelve canonical constants — `SIGNAL_INT`,
`SIGNAL_TERM`, `SIGNAL_HUP`, `SIGNAL_QUIT`, `SIGNAL_USR1`,
`SIGNAL_USR2`, `SIGNAL_PIPE`, `SIGNAL_ALRM`, `SIGNAL_CHLD`,
`SIGNAL_WINCH`, `SIGNAL_TSTP`, `SIGNAL_CONT`. These are XPhage ids,
not operating-system signal numbers: OS numbers differ between
platforms (`SIGUSR1` is 10 on Linux, 30 on macOS and the BSDs), so a
program that hardcodes one is wrong somewhere. `signal_name(sig)`
gives the `"SIGINT"`-style name, `signal_from_name(name)` parses one
back (the `SIG` prefix is optional, case does not matter, unknown
names are `None`), and `signal_supported(sig)` says whether the
platform has the signal at all. There is deliberately no
`SIGNAL_KILL` or `SIGNAL_STOP`: `SIGKILL` and `SIGSTOP` cannot be
caught, blocked or ignored on any POSIX system, so offering them
would be a lie.

## Semantics worth knowing

Standard signals do not queue. If `SIGINT` arrives three times
before the program polls, the kernel may deliver it once, so
`signal_take` counts deliveries observed — a lower bound on arrivals.
Key shutdown logic on "greater than zero", never on an exact number.

Polling latency is the program's choice: a loop that never checks
never notices. Blocking runtime calls — sleep, file locks, socket
reads — resume after the handler runs rather than failing, so a
watched `SIGINT` does not corrupt an in-flight operation; it is
noticed at the next poll. There is one disposition per signal per
process: watching replaces whatever handler was there, and
`signal_default` removes the runtime's. Watching `SIGNAL_CHLD` is
allowed, but the runtime does not reap children for you; the
`process` module still owns waiting, and the count is only a hint
that a child changed state.

On POSIX all twelve signals work. Windows has no POSIX signals; the
C runtime emulates `SIGINT` and `SIGTERM` only, so those two watch
and raise, and every other signal is an `Err(other)` naming the
platform rather than a silent no-op. `SIGTERM` on Windows is
raise-only in practice — no external sender delivers it. WASI has no
signals at all: everything is `Err(other)` the same way.

## Reference

| Group | Pulses |
|---|---|
| Dispositions | `signal_watch`, `signal_ignore`, `signal_default`, `signal_supported` |
| Polling | `signal_pending`, `signal_count`, `signal_take`, `signal_clear`, `signal_wait_timeout` |
| Shutdown pair | `signal_watch_shutdown`, `signal_shutdown_requested`, `signal_take_shutdown` |
| Sending | `signal_raise` |
| Names | `signal_name`, `signal_from_name` |
| Constants | `SIGNAL_INT`, `SIGNAL_TERM`, `SIGNAL_HUP`, `SIGNAL_QUIT`, `SIGNAL_USR1`, `SIGNAL_USR2`, `SIGNAL_PIPE`, `SIGNAL_ALRM`, `SIGNAL_CHLD`, `SIGNAL_WINCH`, `SIGNAL_TSTP`, `SIGNAL_CONT` |
