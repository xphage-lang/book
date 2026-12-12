# Where generics appear

Generic pulses are only the beginning:

- **Generic forges and enums** are first-class too, so your own data
  types can be parameterised the way `Vec<T>`, `Option<T>` and
  `Result<T, E>` are.
- **Nexus bounds** restrict a type parameter to types that provide
  certain behaviour. *Nexuses: Shared Behaviour* introduced the shape with `<T: Animal>`:
  inside such a pulse you may call the nexus's methods on a `T`,
  because the bound guarantees every concrete type supplies them.
