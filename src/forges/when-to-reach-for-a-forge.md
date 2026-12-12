# When to reach for a forge

Use a forge whenever several values travel together and mean something as a
unit: a user, a counter (as in *Understanding Ownership*), a point, a configuration. The
signs are a pulse with a long parameter list of related values, or the same
group of variables being passed around together. A forge turns that group
into a type, the type documents itself through its field names, and `impl`
gives its behaviour a home.

Keep forges focused. A forge whose fields fall into two unrelated groups is
probably two forges; splitting them makes each type easier to understand
and to reuse.
