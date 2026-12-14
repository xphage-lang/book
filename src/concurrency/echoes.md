# Echoes

An **Echo** is a handle to work running on another OS thread,
named for how the result echoes back when the pulse finishes.
Spawn work with `echo_spawn`, check whether it has finished with
`echo_poll`, and collect the result with `echo_wait` — waiting
twice, or from several tasks, is safe. Release the handle with
`echo_free` when you are done with it.

```xphage
~link "task"

pulse main() {
    atom f = echo_spawn(|| -> int { return 42 })
    beam echo_wait(f)
    beam echo_poll(f)
    echo_free(f)
}
```

This prints `42` and then `true`.

For work that should be able to stop early,
`echo_spawn_cancellable` passes a cancellation token to the
work; the work checks `echo_cancelled(token)` and returns when
another task calls `echo_cancel` on the handle. Cancellation is
cooperative: the work decides when to stop, so a blocking call
inside the work is not interrupted.

## Typed Echoes

The int `Echo` is joined by three typed siblings — `EchoStr`,
`EchoFloat` and `EchoBool` — with the same contract:
`echo_str_spawn`, `echo_float_spawn` and `echo_bool_spawn` start
the work, and each has its own `poll`, `wait`, `cancel` and
`free` pulses (`echo_str_wait`, `echo_float_poll`, and so on),
including cancellable forms. A `str` result crosses the thread
boundary as exact bytes, so what echoes back is precisely what
the work returned.

```xphage
{{#include ../../examples/52-echo-typed.xp}}
```

```text
from silicon
3.5
true
```

## Aggregate Echoes

`EchoAgg<T>` carries an aggregate result — a forge, `Vec`, `Map`,
`Set`, or enum — across the same boundary, with the same
spawn/cancellable/poll/wait/cancel/free contract. The type
argument is explicit at spawn:

```xphage
atom e = echo_agg_spawn<Vec<str>>(|| -> Vec<str> {
    shadow v: Vec<str> = spawn Vec<str> {}
    v.push("hello")
    return v
})
atom a = echo_agg_wait(e)
atom b = echo_agg_wait(e)   // independent copy
echo_agg_free(e)
```

The result is boxed in runtime-owned storage and `echo_agg_wait`
copies out, so waiting twice yields two independent values and
mutating one never touches the other.