# Choosing how to organise

A short guide, in order of growth:

1. **One `.xp` file** while you are exploring or the program is small.
2. **Realms** once names need addresses — group related declarations under `Geometry::`, `Billing::`, `App::Models::` paths inside the same file.
3. **An XPM project** once you want dependencies, a manifest and a lockfile — which is to say, once the program matters.
4. **Tri-modular layers** when Logic, UI and Engine concerns start crowding each other in one file; `xphage split` gets you there from where you are.

Each step keeps the previous one's code. Nothing is thrown away as the project grows; it is only given more structure.
