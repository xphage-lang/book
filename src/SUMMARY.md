# Summary

[Foreword](foreword.md)
[Introduction](introduction.md)

# First Steps

- [Getting Started](getting-started.md)
  - [Installation](getting-started/installation.md)
  - [Hello, XPhage!](getting-started/hello-xphage.md)
  - [Hello, XPM!](getting-started/hello-xpm.md)

- [Project: A Score Tracker](project-score-tracker.md)

# Language Fundamentals

- [Common Programming Concepts](common-concepts.md)
  - [Variables: `atom` and `shadow`](common-concepts/variables-atom-and-shadow.md)
  - [Data types](common-concepts/data-types.md)
  - [Tuples](common-concepts/tuples.md)
  - [Operators](common-concepts/operators.md)
  - [Pipelines and f-strings](common-concepts/pipelines-and-f-strings.md)
  - [Functions: `pulse`](common-concepts/functions-pulse.md)
  - [Control flow: `if`, `elif` and `else`](common-concepts/control-flow-if-elif-and-else.md)
  - [Control flow: loops](common-concepts/control-flow-loops.md)

- [Understanding Ownership](ownership.md)
  - [Value semantics by default](ownership/value-semantics-by-default.md)
  - [The three qualifiers in action](ownership/the-three-qualifiers-in-action.md)
  - [Reading a signature](ownership/reading-a-signature.md)
  - [Choosing a qualifier](ownership/choosing-a-qualifier.md)
  - [The checker enforces it](ownership/the-checker-enforces-it.md)
  - [Trust zones: capability lives in Engine](ownership/trust-zones.md)
  - [Layout and check elimination](ownership/layout-and-checks.md)
  - [Where this is going](ownership/where-this-is-going.md)

- [Using Forges to Structure Data](forges.md)
  - [Defining and spawning a forge](forges/defining-and-spawning-a-forge.md)
  - [Mutability: `atom` and `shadow` still apply](forges/mutability-atom-and-shadow-still-apply.md)
  - [Methods with `impl`](forges/methods-with-impl.md)
  - [Associated functions and `Self`](forges/associated-functions-and-self.md)
  - [When to reach for a forge](forges/when-to-reach-for-a-forge.md)

- [Nexuses: Shared Behaviour](nexuses.md)
  - [Defining a nexus and implementing it](nexuses/defining-a-nexus-and-implementing-it.md)
  - [Nexus bounds on generic pulses](nexuses/nexus-bounds-on-generic-pulses.md)
  - [Forge, nexus, or both?](nexuses/forge-nexus-or-both.md)

- [Enums and Pattern Matching](enums-and-probe.md)
  - [Defining an enum](enums-and-probe/defining-an-enum.md)
  - [Matching with `probe` and `diverge`](enums-and-probe/matching-with-probe-and-diverge.md)
  - [The enums you already know: `Option` and `Result`](enums-and-probe/the-enums-you-already-know-option-and-result.md)

# Structuring Programs

- [Packages, Modules and the Tri-Modular Architecture](packages-and-modules.md)
  - [Modules with `~link`](packages-and-modules/modules-with-link.md)
  - [Two architectures, by design](packages-and-modules/two-architectures-by-design.md)
  - [Projects with XPM](packages-and-modules/projects-with-xpm.md)
  - [Spore, the decentralised registry](packages-and-modules/spore-the-decentralised-registry.md)
  - [Choosing how to organise](packages-and-modules/choosing-how-to-organise.md)

- [Realms: Organising Names](realms.md)
  - [Defining a realm](realms/defining-a-realm.md)
  - [Nested realms and `use`](realms/nested-realms-and-use.md)
  - [Types inside a realm](realms/types-inside-a-realm.md)
  - [Realms across the tri-modular layers](realms/realms-across-the-tri-modular-layers.md)

- [Common Collections](collections.md)
  - [Storing lists of values with `Vec<T>`](collections/storing-lists-of-values-with-vec-t.md)
  - [Storing keys and values with `Map<K, V>`](collections/storing-keys-and-values-with-map-k-v.md)
  - [Storing unique values with `Set<T>`](collections/storing-unique-values-with-set-t.md)

- [Error Handling](error-handling.md)
  - [Absence with `Option<T>`](error-handling/absence-with-option-t.md)
  - [Failure with `Result<T, E>`](error-handling/failure-with-result-t-e.md)
  - [Propagating errors with `?`](error-handling/propagating-errors-with.md)
  - [Errors are uniform across the ecosystem](error-handling/errors-are-uniform-across-the-ecosystem.md)

- [Generic Types](generics.md)
  - [Generic pulses](generics/generic-pulses.md)
  - [Where generics appear](generics/where-generics-appear.md)
  - [Why generics cost nothing at runtime](generics/why-generics-cost-nothing-at-runtime.md)

# Building Real Programs

- [Writing Automated Tests](testing.md)
  - [Adding the `test` package](testing/adding-the-test-package.md)
  - [Your first test suite](testing/your-first-test-suite.md)
  - [Testing like the ecosystem does](testing/testing-like-the-ecosystem-does.md)

- [An I/O Project: Building a Command Line Program](io-project.md)
  - [Setting up the project](io-project/setting-up-the-project.md)
  - [Watching XPM work](io-project/watching-xpm-work.md)
  - [The program](io-project/the-program.md)

- [More About XPM and Spore](xpm-and-spore.md)
  - [XPM commands](xpm-and-spore/xpm-commands.md)
  - [Spore, the decentralised registry](xpm-and-spore/spore-the-decentralised-registry.md)
  - [Official packages](xpm-and-spore/official-packages.md)

- [The Standard Library](standard-library.md)
  - [Strings](standard-library/strings.md)
  - [Mathematics](standard-library/mathematics.md)
  - [Files and I/O](standard-library/files-and-i-o.md)
  - [Operating system](standard-library/operating-system.md)
  - [Processes](standard-library/process.md)
  - [JSON](standard-library/json.md)
  - [Collection helpers](standard-library/collection-helpers.md)
  - [Algorithms](standard-library/algorithms.md)
  - [CSV and text encoding](standard-library/csv-and-text-encoding.md)
  - [Regular expressions](standard-library/regex.md)
  - [Dates and times](standard-library/datetime.md)
  - [Clock: monotonic time and deadlines](standard-library/clock.md)
  - [File locks: taking turns between processes](standard-library/filelock.md)
  - [Signals: hearing Ctrl-C without a handler](standard-library/signal.md)
  - [Memory-mapped files: patching bytes in place](standard-library/mmap.md)
  - [Networking](standard-library/networking.md)
  - [Cryptography](standard-library/cryptography.md)
  - [Core](standard-library/core.md)

# Advanced XPhage

- [Backends and Toolchains](backends-and-toolchains.md)
  - [The backends](backends-and-toolchains/the-backends.md)
  - [Toolchains with xforge](backends-and-toolchains/toolchains-with-xforge.md)

- [The Lysogen Memory Model](lysogen-memory-model.md)
  - [Proof foundation and capsule ownership](lysogen-memory-model/proof-and-capsules.md)
  - [Generational handles and trust zones](lysogen-memory-model/handles-and-zones.md)
  - [Layout, check elimination and PGO](lysogen-memory-model/layout-checks-pgo.md)
  - [Echo safety, FFI contracts and the formal core](lysogen-memory-model/echo-ffi-formal-core.md)
  - [The v0.3.2 deepening, measured](lysogen-memory-model/deepening-measured.md)
  - [Diagnostics reference: XP3001–XP3018](lysogen-memory-model/diagnostics.md)

- [More Language Features](more-language-features.md)
  - [Module state with `flux`, events with `emit` / `absorb`](more-language-features/module-state-with-flux-events-with-emit-absorb.md)
  - [Constants: `const` and `global`](more-language-features/constants-with-global.md)
  - [Sized numerics and `char`](more-language-features/sized-numerics-and-char.md)
  - [Talking to the system](more-language-features/talking-to-the-system.md)
  - [Calling C: raw pointers](more-language-features/calling-c-raw-pointers.md)
  - [Diagnostics that teach](more-language-features/diagnostics-that-teach.md)
  - [Style](more-language-features/style.md)

- [Closures and Function Values](closures.md)
  - [The function type: `pulse(T) -> U`](closures/the-function-type-pulse-t-u.md)
  - [Captures are snapshots](closures/captures-are-snapshots.md)
  - [Returning closures](closures/returning-closures.md)

- [Concurrency: Tasks on OS Threads](concurrency.md)
  - [Spawn and join](concurrency/spawn-and-join.md)
  - [Sharing state](concurrency/sharing-state.md)
  - [What is guaranteed, and what is not](concurrency/what-is-guaranteed-and-what-is-not.md)
  - [Task utilities](concurrency/task-utilities.md)
  - [Echoes](concurrency/echoes.md)

- [Fusion UI: Declarative `.xui` Screens](fusion-ui.md)
  - [Your first screen](fusion-ui/your-first-screen.md)
  - [The professional vocabulary](fusion-ui/the-professional-vocabulary.md)

- [Graphics: Windows and Drawing with `gfx`](graphics.md)
  - [Basic 3D](graphics/basic-3d.md)
  - [Installing SDL2](graphics/installing-sdl2.md)
  - [Vulkan](graphics/vulkan.md)

- [Tooling: Formatter, Documentation and Language Server](tooling.md)
  - [Formatting with `xphage fmt`](tooling/formatting.md)
  - [Documentation with `xphage doc`](tooling/documentation.md)
  - [The language server](tooling/language-server.md)
  - [Editor support: the VS Code extension](tooling/vs-code-extension.md)

# Reference

- [Appendix](appendix.md)
  - [A — Keywords](appendix/a-keywords.md)
  - [B — Operators and symbols](appendix/b-operators-and-symbols.md)
  - [C — Useful tools](appendix/c-useful-tools.md)
  - [D — Where to go next](appendix/d-where-to-go-next.md)
