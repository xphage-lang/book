# Introduction

XPhage is a general-purpose compiled language. You write `.xp` files, compile them to native binaries, and ship them on Linux, macOS and Windows, on x86_64 and ARM64.

## Who this book is for

- Beginners who want one friendly file to start with — the `.xp` single-file architecture.
- Experienced developers who want structure as projects grow — the tri-modular `.xh` / `.xui` / `.xp0` architecture.
- Builders who want a real ecosystem: package manager, registry, toolchain manager and official packages.

## How this book is organised

Like the best language books, we alternate **concept chapters** with **project chapters**. You will install the toolchain, write your first program, learn the core concepts, then build a real command-line tool with official packages.

## The shape of XPhage

```xphage
pulse main() {
    beam "Hello, XPhage!"
}
```

Functions are `pulse`s, printing is `beam`, immutable bindings are `atom`s and mutable ones are `shadow`s. Semicolons are optional — one statement per line is the house style.
