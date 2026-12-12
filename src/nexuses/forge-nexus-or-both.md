# Forge, nexus, or both?

The two tools answer different questions, and real types often use both:

- A **forge** answers *what does this value hold?* — fields, types,
  defaults.
- An inherent **`impl`** answers *what can this specific type do?* —
  methods only it needs.
- A **nexus** answers *what do these types have in common?* — behaviour
  generic code can rely on, whoever provides it.

Reach for a nexus when you find yourself writing the same pulse twice for
two types, or when you want to state a contract — "anything that can speak,
be named and count its legs can be introduced" — and let types opt in.
