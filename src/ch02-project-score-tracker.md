# Project: A Score Tracker

Let's build something small but real: a program that reads scores from JSON, averages them, and reports a grade. It uses the standard library `json` module, collections, loops and pattern matching — most of which later chapters explain in depth. Type it in and run it; understanding every line comes next.

```xphage
{{#include ../examples/16-json.xp}}
```

```text
name: Ada
3 scores, first 92
{
  "name": "Ada",
  "scores": [
    92,
    88,
    95
  ]
}
invalid JSON correctly rejected
```

Notice the pattern you will see everywhere in XPhage: fallible operations return `Result`, optional values are `Option`, and `probe`/`diverge` handles every case explicitly. No exceptions, no null surprises.
