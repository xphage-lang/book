# Cryptography

The `crypt` module hashes, encrypts and signs — SHA-256/512,
HMAC-SHA256, AES-256-GCM, RSA, Ed25519 and X25519, secure
random, UUIDs and hex/base64/base32 encoding — written in
XPhage over OpenSSL, loaded at runtime:

```xphage
{{#include ../../examples/30-crypt.xp}}
```

```text
ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad
aGVsbG8=
hello
secret message
true
false
```

Binary values (digests, keys, ciphertext, signatures) are hex
strings. A fresh random IV per AES message is yours to generate
(`aes_generate_iv`), as is key custody; `aes_decrypt` returns
`""` when authentication fails, and the `*_verify` pulses return
`false` for an invalid signature. If OpenSSL 3 or 4 is not
installed, the module panics loudly naming what to install
rather than answering with a stub. SHA-1/MD5 are present for
interoperability only — not for security.
