# Operating system

The `os` module is the program's window onto its environment: what
platform it is running on, what variables and arguments it was given,
what time it is, and how to run other programs. Lookups return
`Option` (a variable may simply not be set); operations that can fail
return `Result<_, IoError>`, the same error type as
[Files and I/O](files-and-i-o.md).

```xphage
{{#include ../../examples/15-os.xp}}
```

## Platform and machine

`os_platform` and `os_arch` name the target (`linux`, `macos`,
`windows`; `x86_64`, `aarch64`), `os_is_64bit` and `os_name` round out
the picture, and `os_cpu_count` reports how many cores are available
— the number to size a task pool by (*Concurrency*). `os_hostname`,
`os_username` and `os_cpu_model` identify the machine and user, and
`os_total_ram_mb`, `os_free_ram_mb` and `os_uptime_ms` report its
resources.

## Environment and arguments

`os_env_get` returns `Option<str>`, `os_env_has` tests presence, and
`os_env_set` writes a variable for the current process as a `Result`;
`os_env_remove` removes one (idempotently — removing an absent
variable is still `Ok`), which is what a driver needs before
spawning a child with a controlled environment. For tools that
print diagnostics, `os_stdin_is_tty`, `os_stdout_is_tty` and
`os_stderr_is_tty` say whether each stream is a terminal, so colour
can be offered only where it will be seen, and `os_which(name)`
looks a program up on `PATH` as an `Option<str>` — the way to find
the system linker without hard-coding where it lives.
`os_env_all` snapshots every environment variable as a
`Map<str, str>` — later set/remove calls do not change the
snapshot, and a variable set to the empty string stays
present — which is how a driver records the environment it
was invoked with.
Command-line arguments come from `os_argc`, `os_arg(i)` (an `Option`,
so an out-of-range index is absence rather than a crash) and
`os_args`, which returns them all as a `Vec<str>`. `os_pid` and
`os_ppid` identify the process and its parent, and `os_exit(code)`
ends the program from anywhere with the given status.

## Directories

`os_cwd` and `os_chdir` read and change the working directory.
`os_home_dir` and `os_config_dir` locate the user's home and
configuration directories as `Option`s, and `os_temp_dir` names the
temporary directory — use these instead of hard-coding paths, and the
same program works on every platform.

## Running commands

`os_exec` runs a shell command, waits for it, and returns its exit
code; `os_exec_detach` starts one without waiting. This is the pulse
the ecosystem's own tools are built on — XPM and xforge drive the
compiler through it — and it is equally at home in build scripts and
automation written in XPhage. When the arguments are computed rather
than typed — a path that may contain a space, a list built at runtime
— reach for the `process` module instead ([Processes](process.md)):
it spawns from an argument vector with no shell involved, feeds
stdin, captures stdout and stderr separately, and can poll, time
out and kill the child.

## Time

`os_time_ms` and `os_time_ns` read the clock as Unix timestamps,
`os_sleep` pauses the current task, and `os_date`, `os_time` and
`os_datetime` format the current moment as text.
`os_timestamp_to_date` and `os_date_to_timestamp` convert between
timestamps and dates, `os_weekday` and `os_weekday_name` name the day
of the week, `os_is_leap_year` answers the calendar question, and
`os_format_duration_ms` renders a millisecond count for people —
`90061000` becomes `1d 1h`. For instants you compute with, rather
than merely display, reach for the `datetime` module
([Dates and times](datetime.md)). These are wall-clock readings,
though: a clock change can step them, so for measuring how long
something took, or for a deadline, use the monotonic `clock` module
([Clock](clock.md)) instead.

```xphage
{{#include ../../examples/42-os-more.xp}}
```

```text
args 1, pid positive? true
cpu count positive? true
home set? true
temp dir set? true
env has PATH? true
2024-04-05 was a Friday
duration: 1d 1h
leap 2024? true, leap 2023? false
slept 1 ms
```

## Reference

| Group | Pulses |
|---|---|
| Platform | `os_platform`, `os_arch`, `os_is_64bit`, `os_name`, `os_cpu_count`, `os_cpu_model`, `os_hostname`, `os_username`, `os_total_ram_mb`, `os_free_ram_mb`, `os_uptime_ms` |
| Environment | `os_env_get`, `os_env_set`, `os_env_has`, `os_env_remove`, `os_env_all`, `os_which`, `os_stdin_is_tty`, `os_stdout_is_tty`, `os_stderr_is_tty` |
| Arguments and process | `os_argc`, `os_arg`, `os_args`, `os_pid`, `os_ppid`, `os_exit`, `os_exec`, `os_exec_detach` |
| Directories | `os_cwd`, `os_chdir`, `os_home_dir`, `os_config_dir`, `os_temp_dir` |
| Time | `os_time_ms`, `os_time_ns`, `os_sleep`, `os_date`, `os_time`, `os_datetime`, `os_timestamp_to_date`, `os_date_to_timestamp`, `os_weekday`, `os_weekday_name`, `os_is_leap_year`, `os_format_duration_ms` |
