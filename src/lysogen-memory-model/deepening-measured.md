# The v0.3.2 deepening, measured

The seven phases shipped through v0.3.0 are real but bounded.
An audit of what they actually covered found the gaps, and
v0.3.2 closes them. Every number on this page is measured —
`benchmarks/RESULTS.md` in the compiler repository, median of
5 runs on an x86_64 Linux machine (AMD EPYC 9D25), each
variant required to print the identical checksum. Nothing
here is estimated; where a tool was absent on the benchmark
machine (Kotlin), the file says so instead of inventing a
column.

## Automatic capsule placement

The `capsule_loop` shape allocates aggregates per iteration
and lets none of them escape. With an explicit capsule, with
automatic placement, and with `--no-auto-capsule`:

| Backend | Explicit capsule | Auto-capsule | `--no-auto-capsule` |
|---|---|---|---|
| transpiler | 32 ms | 31 ms | 31 ms |
| XIL | 19 ms | 18 ms | 19 ms |
| Lysogen | 18 ms | 18 ms | 32 ms |
| LLVM | 7 ms | 7 ms | 19 ms |

Automatic placement matches the hand-written capsule on the
backends where arena allocation matters — Lysogen 32 ms heap
baseline to 18 ms, LLVM 19 ms to 7 ms — and is unchanged
within noise where it does not. The profitability bound is
part of the measurement story: a single large scalar `Vec`
stays on the heap, because arena growth copies measured
slower there.

## PGO training overhead and guided speedup

`probe_dispatch`, un-guided / training / guided per backend.
Before v0.3.2 the training run measured 2229 ms, about 11.6×
un-guided, because every counter hit was a string-keyed
runtime call. With integer site ids:

| Backend | Un-guided | Training | Guided | Training overhead | Guided speedup |
|---|---|---|---|---|---|
| transpiler | 143 ms | 227 ms | 56 ms | 1.58× | 2.56× |
| XIL | 288 ms | 337 ms | 166 ms | 1.17× | 1.73× |
| Lysogen | 188 ms | 300 ms | 97 ms | 1.59× | 1.94× |
| LLVM | 132 ms | 212 ms | 44 ms | 1.60× | 2.99× |

Guided output is identical to un-guided on every backend,
including the wildcard-first regression case.

## Register allocation

Linear-scan allocation in Lysogen native, A/B with
`XPHAGE_NO_REGALLOC=1`: an int-heavy loop measured 678 ms
without allocation vs 607 ms with it.

## The wider suite, for context

The same results file re-measures the general suite per
backend against C, C++ and Rust on the same machine — for
example `loop_sum` at 148 ms transpiler / 156 ms XIL /
202 ms Lysogen / 163 ms LLVM against 148 ms C and 156 ms
Rust, and HTTP keep-alive at 6727 req/s transpiler,
12677 req/s XIL, 5730 req/s Lysogen, 4744 req/s LLVM
(loopback, one connection, 2000 requests). The
Lysogen-deepening programs — `capsule_loop` in its three
legs, `world_churn`, `layout_soa`, `probe_dispatch` PGO legs
— are part of the suite now, so future releases measure
against these numbers rather than restating them.

## Parity evidence

The golden suite runs on the Lysogen backend as parity
evidence since v0.3.2: 483 checks (477 output-parity plus 6
named-diagnostic allowlist entries for constructs Lysogen
rejects explicitly), alongside 483 transpiler, 483 XIL and
484 LLVM, plus the 58-check native harness. The same program
producing the same observable behaviour on every backend is
the model's oldest promise; this is the count that backs it
in v0.3.2.
