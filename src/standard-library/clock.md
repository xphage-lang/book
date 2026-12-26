# Clock: monotonic time and deadlines

The `clock` module answers "how long", where
[Operating system](operating-system.md) and
[Dates and times](datetime.md) answer "what time is it". That
distinction matters because `os_time_ms` and `os_time_ns` read the
*wall clock*, which NTP, a manual clock change or a virtual-machine
time sync can step forwards or backwards at any moment. A timeout, a
benchmark or a retry delay measured on the wall clock can therefore
come out negative, or hours long, through no fault of the program.
The clock in this module is *monotonic*: it never steps, only
advances (its rate may be slewed slightly by NTP, never jumped), so
an interval measured with it is always the interval that passed. It
also sleeps precisely: a sleep here lasts at least as long as you
asked for.

```xphage
{{#include ../../examples/68-clock.xp}}
```

```text
readings never decrease: true
resolution is positive: true
1234567 ns later, measured back: 1234567
slept at least 1500 us: true
deadline already passed: false
time remaining is positive: true
deadline passed after sleep_until: true
remaining is now signed past zero: true
past deadline returns at once: true
```

## Instants and intervals

`clock_now` reads the monotonic clock as an `Instant`. An `Instant`
is not a date or a time of day and cannot be turned into one: its
epoch is unspecified (boot time on POSIX, the performance-counter
origin on Windows), so a reading means nothing across processes or
reboots — only differences inside one run mean anything. Never feed
a wall-clock timestamp from `os_time_ns` into these pulses; the two
clocks do not share an origin.

`clock_elapsed_ns(start)`, `clock_elapsed_us(start)` and
`clock_elapsed_ms(start)` measure how long it has been since
`start`, and are never negative for a start taken from `clock_now`.
This is the benchmarking shape: read `clock_now`, do the work, read
the elapsed time. `clock_since_ns(later, earlier)` is the exact
difference between two instants you already hold — negative when
`later` is in fact the earlier point — and `clock_add_ns(t, n)` is
the instant `n` nanoseconds after `t`, with `n` allowed to be
negative. Both are pure arithmetic and read no clock.

For code that wants a plain integer rather than an `Instant` — a
deadline field, a log stamp that only needs ordering —
`clock_monotonic_ns`, `clock_monotonic_us` and
`clock_monotonic_ms` are the raw readings. Successive readings
never decrease. `clock_resolution_ns` reports the clock's
granularity, the smallest difference it can report; that is not a
promise that a sleep wakes that promptly, because scheduling can
always overshoot, on every platform.

## Deadlines

`clock_deadline_after_ns(n)`, `clock_deadline_after_us(n)` and
`clock_deadline_after_ms(n)` fix a deadline `n` units from now; a
non-positive `n` is a deadline that has already passed.
`clock_remaining_ns(deadline)` is how long is left, signed on
purpose: once the deadline passes it goes negative, and how far
past is information a polling loop wants. `clock_expired(deadline)`
is the boolean form, and `clock_sleep_until(deadline)` sleeps until
the deadline, returning immediately if it has already passed.

This is the supervision shape: fix the deadline once, and after
every wakeup recompute the remainder from the deadline instead of
restarting a full timeout, so interruptions cannot stretch the
total wait. It pairs naturally with polling a child process
([Processes](process.md)): poll with `proc_try_wait`, sleep briefly,
and stop when `clock_expired` says the deadline has passed.

## Sleeping precisely

`clock_sleep_ns(n)` and `clock_sleep_us(n)` sleep *at least* `n`
nanoseconds or microseconds. A non-positive `n` returns
immediately. On POSIX the sleep is resumed with the remaining
interval if a signal handler runs during it, so an interruption
does not shorten it; scheduling may always make a sleep longer,
never shorter. `os_sleep(ms)` remains the coarse millisecond form
— there is deliberately no `clock_sleep_ms` duplicate of it, since
`clock_sleep_ns(ms * 1000000)` says the same thing.

## Platform notes

On POSIX (Linux, macOS, the BSDs, Android) the module reads
`CLOCK_MONOTONIC` and sleeps with `nanosleep`; on Windows it reads
the performance counter, the monotonic interval clock Microsoft
documents for exactly this, and sleeps with `Sleep` for the bulk of
a long sleep plus a short counter spin for the final couple of
milliseconds, so a sub-millisecond sleep is not rounded up to a
whole timer tick. Whether time spent suspended (sleep or
hibernate) counts towards an interval is the platform clock's
choice — `CLOCK_MONOTONIC` excludes it on Linux, the Windows
performance counter includes it — and nothing here promises either
way. The Windows path is syntax-checked against the MinGW headers;
the POSIX path is the one exercised by the compiler's golden tests
on every backend.

## Reference

| Group | Pulses |
|---|---|
| Reading the clock | `clock_now`, `clock_monotonic_ns`, `clock_monotonic_us`, `clock_monotonic_ms`, `clock_resolution_ns` |
| Intervals | `clock_elapsed_ns`, `clock_elapsed_us`, `clock_elapsed_ms`, `clock_since_ns`, `clock_add_ns` |
| Deadlines | `clock_deadline_after_ns`, `clock_deadline_after_us`, `clock_deadline_after_ms`, `clock_remaining_ns`, `clock_expired`, `clock_sleep_until` |
| Sleeping | `clock_sleep_ns`, `clock_sleep_us` |
| Types | `Instant` (`ns`) |
