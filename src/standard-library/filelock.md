# File locks: taking turns between processes

The `filelock` module lets cooperating processes take turns on a
file: a package manager updating its index, a build tool writing its
cache, a program that must run only once. The `task` module's mutex
orders threads inside one process and says nothing to another
process; a file lock is the inter-process form. The operating system
releases the lock when the holder exits — crash included — which is
what makes it stronger than a pidfile, whose stale contents every
reader must second-guess.

```xphage
{{#include ../../examples/69-filelock.xp}}
```

```text
held before acquire: false
exclusive held: true
second exclusive contended
held while locked: true
shared holders coexist
lock file cleaned up: true
```

## Exclusive and shared

`filelock_exclusive(path)` waits until the exclusive lock is
granted and holds it until `filelock_release`. Exclusive excludes
every other lock. `filelock_shared(path)` waits for a shared lock:
other shared holders may coexist, an exclusive holder keeps it
waiting. The lock file is created empty when missing; it usually
carries no data. Lock a dedicated `.lock` sibling rather than the
data file you rewrite by rename — a rename replaces the file, and
the lock stays with the old one.

Releasing is exactly once. Releasing a consumed or forged handle
panics by name, like task and process handles, so it can never
unlock somebody else's lock. Dropping a `FileLock` without releasing
holds the lock until the process exits.

## Trying, and trying with a deadline

`filelock_try_exclusive(path)` and `filelock_try_shared(path)` never
wait. Contention is a normal answer, not an error: `Ok(Some(lock))`
when granted, `Ok(None)` when an incompatible lock is already held.
That is the single-instance shape — try, and exit politely when
another copy is already running.

`filelock_exclusive_timeout(path, ms)` and
`filelock_shared_timeout(path, ms)` keep retrying until granted or
the deadline passes (`Ok(None)` then). The deadline is measured on
the monotonic clock, so a wall-clock step cannot stretch or shrink
the wait; `ms <= 0` is a single try.

`filelock_probe(path)` answers `Ok(true)` when an exclusive lock is
held right now. It is a snapshot for diagnostics and status lines —
the answer can change the moment it returns — so never use it to
decide that proceeding is safe. Take the lock for that.

## Semantics worth knowing

On POSIX the lock is *advisory*: it orders processes that all take
the lock, and a process that never asks can still read and write the
file. The lock belongs to the open file description, not the
process, so a second acquire of the same path in the same process
contends with the first, exactly as another process would. There is
no re-entrancy and no atomic upgrade from shared to exclusive;
releasing and re-acquiring is the only conversion, and another
waiter may slip in between. Waiters are not served fairly on every
platform. Locks are for local files: on network filesystems the
underlying call may be emulated or absent. At most 64 locks may be
held at once per process.

On Windows the lock covers the whole file and is mandatory for other
handles' input and output on it, which is stronger than POSIX
advisory — another reason to lock a dedicated `.lock` file rather
than data. WASI has no file locks: every acquire there is an
`Err(other)` naming the sandbox instead of pretending.

## Reference

| Group | Pulses |
|---|---|
| Blocking acquire | `filelock_exclusive`, `filelock_shared` |
| Nonblocking | `filelock_try_exclusive`, `filelock_try_shared` |
| With deadline | `filelock_exclusive_timeout`, `filelock_shared_timeout` |
| Release and inspect | `filelock_release`, `filelock_path`, `filelock_mode`, `filelock_is_exclusive`, `filelock_is_shared` |
| Snapshot | `filelock_probe` |
| Types | `FileLock` (`handle`, `path`, `mode`); `FILELOCK_SHARED`, `FILELOCK_EXCLUSIVE` |
