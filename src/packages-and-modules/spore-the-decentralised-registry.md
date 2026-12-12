# Spore, the decentralised registry

Packages are published through Spore, a decentralised registry with a deliberate design: Spore stores no package code. Each registry entry pins a commit in the publisher's own git repository — on any git host, not only GitHub — together with a SHA-256 tree checksum. Publishing opens a pull request against the registry; automated validation checks the entry, and a maintainer approves and merges it. There is no auto-merge.

For you as a user, the experience is simple: `xpm add <package>` resolves the entry, fetches the pinned commit, verifies the checksum, and records the pin in your lockfile. For you as a publisher, your code stays in your repository under your control; the registry holds only the pin. The official packages — `cli`, `test`, `log`, `json`, `http`, `toml` and `rand` — are published exactly this way, each in its own repository.
