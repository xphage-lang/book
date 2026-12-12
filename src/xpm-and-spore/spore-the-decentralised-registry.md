# Spore, the decentralised registry

Browse packages at <https://xphage-lang.github.io/Spore>. Spore
stores no package code: each entry pins a commit in the publisher's
repository with a SHA-256 tree checksum. Your code stays in your
repository, on whatever git host you choose; Spore holds only the
pin, the checksum and the metadata.

Publishing opens a pull request against the registry. Automated
validation checks the entry — format, pin and checksum — and a
maintainer reviews and merges it; there is no auto-merge. Package
pages show documentation fetched from the pinned commit, download
counts, versions, dependencies and the packages that depend on
yours, so what you read on the page is what the pin contains.

When XPM installs a package it fetches from the publisher's
repository at the pinned commit and verifies the checksum before
compiling. If the source does not match the pin, the build stops —
supply-chain integrity is checked on every install, not assumed.
