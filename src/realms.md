# Realms: Organising Names

As a program grows, its names need addresses. A `realm` is XPhage's
namespace: a named group of related declarations — `forge`s, `pulse`s,
`const`s, `nexus`es and their `impl`s — that you reach through a path
such as `Geometry::circle_area` or `App::Models::User`.

Realms answer the question *"where does this belong?"* at a glance. A
reader who meets `Zoo::Lion` knows the type lives with the zoo code, and
a reader who meets `Billing::total` knows which total is meant without
searching the file. Modules with `~link` divide code between files and
libraries; realms divide the names inside a program into neighbourhoods.

In this chapter:

- [Defining a realm](realms/defining-a-realm.md)
- [Nested realms and `use`](realms/nested-realms-and-use.md)
- [Types inside a realm](realms/types-inside-a-realm.md)
- [Realms across the tri-modular layers](realms/realms-across-the-tri-modular-layers.md)

## Summary

A realm groups declarations under a name, `::` walks the path to a
member, and `use` brings a member into scope under its short name.
Realms nest, they hold every kind of declaration the language has, and
they work the same in a single `.xp` file and across the tri-modular
layers. Next, the collections every program reaches for.
