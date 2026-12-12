# What is guaranteed, and what is not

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
