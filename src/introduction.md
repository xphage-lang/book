# Introduction

**XPhage is a compiled, strongly typed, general-purpose programming language** — created by Nahid Hasan under AeonCoreX, based in Bangladesh, with a single design promise:

> **Medium learning curve. Rust-level performance ambition. No compromise on memory safety.**

Most languages force a choice: easy to learn *or* fast *or* safe. XPhage refuses that trade. It is designed so a beginner can write a working program on day one, and the same language carries that program to a native binary on Linux (x86_64 and ARM64), macOS (arm64) and Windows (x86_64 and ARM64).

## The philosophy

**Ownership without the pain.** Memory safety in XPhage comes from value semantics by default and explicit borrowing at function boundaries — `own`, `ref`, `mut_ref` in the signature tell the whole story. The direction is Rust-inspired but deliberately simpler: the compiler teaches rather than blocks, and the learning curve stays medium while ownership and diagnostics are raised toward Rust level release by release. Chapter 4 explains the model as it stands today.

**Two architectures, intentionally.** XPhage has a beginner on-ramp and a structure for growth, and neither is an afterthought:

- **`.xp` single file** — everything in one file. Start here.
- **Tri-modular** — `.xh` Logic, `.xui` UI, `.xp0` Engine. As a project grows, the layers separate concerns the way real systems separate them: declarations and types in Logic, interface in UI, execution in Engine. `xphage split` converts a single file into the three layers when you are ready.

**An ecosystem, not just a compiler.** A language lives or dies by its tooling, so XPhage ships the whole system: **xforge** installs and updates toolchains rustup-style, **XPM** builds projects and manages dependencies cargo-style, and **Spore** is a decentralised package registry — packages live in their publishers' own git repositories on any git host, pinned by commit and SHA-256 checksum, maintainer-approved. The ecosystem tools are written in XPhage itself.

**Honest engineering.** Fallible operations return `Result`, absence is `Option`, errors are values you handle with `probe` — no exceptions, no null. Compiler diagnostics carry stable error codes, source spans and help text. What the book shows is what the current compiler does: every example is compiled and run against the latest compiler.

## Who this book is for

- Beginners who want one friendly file and a real ecosystem behind it.
- Experienced developers who want structure, ownership and native performance without Rust's learning cliff.
- Builders who want to publish packages to a decentralised registry from any git host.

## How this book is organised

Concept chapters alternate with project chapters. You will install the toolchain, write your first program, learn the core concepts, then build a real command-line tool with the official packages.

## The shape of XPhage

```xphage
pulse main() {
    beam "Hello, XPhage!"
}
```

Functions are `pulse`s, printing is `beam`, immutable bindings are `atom`s and mutable ones are `shadow`s. Semicolons are optional — one statement per line is the house style.

*From Silicon to the Stars.*
