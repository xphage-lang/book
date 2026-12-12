# B — Operators and symbols

| Symbol | Meaning |
|---|---|
| `~link "mod"` | Link a module or package |
| `f"..."` | Interpolated string |
| `|>` | Pipeline |
| `->` | Return type / probe arm |
| `..` | Half-open range |
| `?` | Propagate `Option`/`Result` |
| `+=` `-=` `*=` `/=` | Compound assignment |

A few reminders from the chapters: `?` returns the error to the
caller (*Error Handling*), `|>` passes a value through functions left to
right (*The Standard Library*), and `0..n` stops before `n`, which is why index
loops over collections use it (*Common Collections*). Semicolons are fully
optional; one statement per line is the house style.
