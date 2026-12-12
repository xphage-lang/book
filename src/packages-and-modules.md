# Packages, Modules and the Tri-Modular Architecture

As a program grows, two kinds of organisation matter: how your code is divided up, and how it reuses code other people wrote. This chapter covers both — modules linked with `~link`, projects managed by XPM, packages published through Spore, and XPhage's tri-modular architecture for larger codebases. *More About XPM and Spore* returns to XPM and Spore in depth.

In this chapter:

- [Modules with `~link`](packages-and-modules/modules-with-link.md)
- [Two architectures, by design](packages-and-modules/two-architectures-by-design.md)
- [Projects with XPM](packages-and-modules/projects-with-xpm.md)
- [Spore, the decentralised registry](packages-and-modules/spore-the-decentralised-registry.md)
- [Choosing how to organise](packages-and-modules/choosing-how-to-organise.md)

## Summary

`~link` brings in standard library modules explicitly. The `.xp` single file and the tri-modular `.xh`/`.xui`/`.xp0` layers are two views of one architecture, with `xphage split` converting between them and the compiler validating the layers. XPM manages projects and dependencies with a manifest and a pinned, checksummed lockfile, and Spore publishes packages decentralised — code in the publisher's repository, pins in the registry. Next, the collections every program reaches for.
