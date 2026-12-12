# Module state with `flux`, events with `emit` / `absorb`

`flux` is the language's module-level mutable state. `absorb`
registers a handler for a named event; `emit` fires it. Together
they give a module a memory and a way to react:

```xphage
{{#include ../../examples/21-flux-events.xp}}
```

```text
purchase: book (count 1)
purchase: pen (count 2)
```

Each purchase updates the `flux` counter and last-event name, then
emits `"purchase"`; the `absorb` handler reads the updated state and
reports it. Use `flux` sparingly and deliberately — shared mutable
state is powerful precisely because every pulse in the module can
see it.
