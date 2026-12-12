# Error Handling

Programs fail in ordinary ways: a user id that does not exist, a
division by zero, a file that is not there. XPhage has no exceptions
and no null, so these situations cannot hide. Absence is `Option<T>`;
failure is `Result<T, E>`. Both are ordinary values, and the compiler
makes you decide what happens in each case.

In this chapter:

- [Absence with `Option<T>`](error-handling/absence-with-option-t.md)
- [Failure with `Result<T, E>`](error-handling/failure-with-result-t-e.md)
- [Propagating errors with `?`](error-handling/propagating-errors-with.md)
- [Errors are uniform across the ecosystem](error-handling/errors-are-uniform-across-the-ecosystem.md)
