# Using Forges to Structure Data

A `forge` is XPhage's struct: a named type that groups related fields
together. Where a tuple or a handful of loose variables would force you to
remember which value means what, a forge gives every piece of data a name
and a type, and lets you attach behaviour to the type with `impl`.

This chapter covers defining a forge, creating values with `spawn`, reading
and writing fields, and writing methods. The next chapter shows how forges
share behaviour through nexuses.

In this chapter:

- [Defining and spawning a forge](forges/defining-and-spawning-a-forge.md)
- [Mutability: `atom` and `shadow` still apply](forges/mutability-atom-and-shadow-still-apply.md)
- [Methods with `impl`](forges/methods-with-impl.md)
- [When to reach for a forge](forges/when-to-reach-for-a-forge.md)

## Summary

A `forge` groups named, typed fields with defaults; `spawn` creates values,
supplying only the fields you care about; dot notation reads and — for a
`shadow` binding — writes fields; and `impl` attaches methods that operate
through `self`. Next, nexuses let different forges promise the same
behaviour.
