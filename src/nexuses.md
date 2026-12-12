# Nexuses: Shared Behaviour

A `nexus` is XPhage's trait: a named set of methods that a type can
promise to provide. Forges from *Using Forges to Structure Data* say what data a type holds; a
nexus says what a type can *do*. Once several types implement the same
nexus, generic code can work with any of them, confident that the promised
methods exist.

In this chapter:

- [Defining a nexus and implementing it](nexuses/defining-a-nexus-and-implementing-it.md)
- [Nexus bounds on generic pulses](nexuses/nexus-bounds-on-generic-pulses.md)
- [Forge, nexus, or both?](nexuses/forge-nexus-or-both.md)

## Summary

A nexus declares methods, optionally with default bodies; `impl Nexus for
Type` provides them, with `pulse` omitted and `self` implicit; and a bound
such as `<T: Animal>` lets generic pulses rely on the promise. Next we
turn from shared behaviour to values that come in several shapes: enums
and pattern matching.
