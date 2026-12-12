# JSON

*Project: A Score Tracker* met `json`: `json_parse` returns `Result<Json, JsonError>`,
accessors return `Option`, `json_stringify_pretty` sorts keys.
Building is the mirror image, from `json_object_empty()`:

```xphage
{{#include ../../examples/28-json-build.xp}}
```
