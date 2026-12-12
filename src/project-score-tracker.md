# Project: A Score Tracker

In this chapter we will build something small but real: a program that reads a student's scores from JSON, reports what it found, prints the document back in a readable form, and proves that malformed JSON is rejected rather than crashing the program. Along the way you will meet most of the ideas the next few chapters explain in depth — linking a standard library module, functions, `Option`, `Result`, and pattern matching with `probe` and `diverge`.

Do not worry if you do not understand every line yet. Type the program in, run it, and then read the walkthrough. That order — working code first, explanation second — is how this book teaches.

## Setting up the project

If you followed *Getting Started*, you can put this in a single file, say `main.xp`, and run it with:

```sh
xphage main.xp
```

Or scaffold a project and run it through XPM:

```sh
xpm new score-tracker
cd score-tracker
xpm run
```

Either way, the program itself is the same. Here it is in full:

```xphage
{{#include ../examples/16-json.xp}}
```

Run it and you should see:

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

## Linking a module

The first line of code, `~link "json"`, links the standard library `json` module into the program. That is what makes names such as `json_parse`, `json_get` and `json_stringify_pretty` available. *Packages, Modules and the Tri-Modular Architecture* covers modules properly; for now, remember the shape: one `~link` line per module you use.

## Handling absence: `Option`

JSON is loosely structured — a key you ask for might not exist, and a value might not be the type you expected. XPhage models that honestly. Accessors such as `json_get` return an `Option<Json>`: either `Option.Some(value)` when there is something there, or `Option.None` when there is not. There is no null to forget to check.

The helper pulse `or_null` shows the standard way to deal with an `Option`: `probe` the value, and write a `diverge` arm for each case. In the `Some` arm, the payload is bound to the name `v` and returned. In the `None` arm, we return `Json.Null`, a real JSON value that the rest of the program can keep working with safely.

## Handling failure: `Result`

Parsing can fail outright, so `json_parse` returns a `Result`: either `Result.Ok(doc)` with the parsed document, or `Result.Err(e)` with an error. Again, `probe` handles both arms explicitly. Inside the `Ok` arm the program asks the document for its `"name"` field, converts it to a string with `json_as_string` — another `Option`, probed the same way — and then looks at the `"scores"` array: `json_len` reports how many scores there are, and `json_at` fetches the first one.

Notice how the nesting reads. Each `probe` answers one question — *did it parse? is the name there? is it a string?* — and each arm says exactly what happens in that case. Nothing is silently assumed.

## Printing the document back

`json_stringify_pretty(doc)` turns the parsed document back into text, indented for reading. Keys come out sorted, which is why `"name"` appears before `"scores"` in the output. Round-tripping like this — parse, inspect, print — is the backbone of many real tools: configuration loaders, API clients and data pipelines all start here.

## Proving the failure path works

The last part of `main` feeds deliberately broken JSON, `"{not json}"`, to `json_parse`. The `Ok` arm would print `unexpected success`; the `Err` arm prints `invalid JSON correctly rejected`. Writing a check like this into a young program is a good habit: the error path is code too, and it deserves to be exercised. *Writing Automated Tests* turns this habit into proper automated tests.

## What you have seen

Even in this short program, the pattern you will see everywhere in XPhage is already visible:

- Fallible operations return `Result`; optional values are `Option`.
- `probe` and `diverge` handle every case explicitly.
- No exceptions, and no null surprises.

The next chapter slows down and explains the building blocks — variables, types, functions and control flow — one at a time.

## Try it yourself

1. Change the scores in the JSON text and run the program again. Confirm that the count and the first score follow your edit.
2. Rename the `"name"` key in the JSON text (but not in the code). Which line of output changes, and why does the program still run?
3. Break the JSON in a different way — remove a closing bracket, for example — and confirm it is still rejected.
