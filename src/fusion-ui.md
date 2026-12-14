# Fusion UI: Declarative `.xui` Screens

Fusion UI is XPhage's own GPU UI framework — no JVM, no Compose,
no HTML: an own engine with platform-wise native rendering, in
the spirit of Flutter and Slint. It lives in its own repository
([xphage-lang/fusion-ui](https://github.com/xphage-lang/fusion-ui))
as a package, and the `.xui` layer of the tri-modular
architecture is where you describe screens for it. `.xui` is part
of the XPhage ecosystem, not a separate language: the compiler
lowers it natively (since v0.2.1), and its vocabulary follows
XPhage style.

There is no Fusion release yet — it ships when a stable version
builds real Android and web apps — but the `.xui` lowering, the
engine and the phone/web proofs are real and tested today, and
this chapter documents exactly what the current compiler does.
