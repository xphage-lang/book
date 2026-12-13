# Cryptography

The `crypt` module hashes, encrypts and signs — SHA-256/512,
HMAC-SHA256, AES-256-GCM, RSA, Ed25519 and X25519, secure random,
UUIDs and hex/base64/base32 encoding — written in XPhage over
OpenSSL, loaded at runtime. If OpenSSL 3 or 4 is not installed, the
module stops loudly naming what to install rather than answering
with a stub. Binary values — digests, keys, ciphertext, signatures —
are hex strings throughout, so they print, store and compare like any
other text.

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

## Hashing and message authentication

`hash_sha256` and `hash_sha512` digest a string, `hash_file_sha256`
digests a file, and `hash_hmac_sha256` authenticates a message with
a key. `hash_sha1` and `hash_md5` are present for interoperability
with systems that still speak them — reach for SHA-256 when the
choice is yours.

## Symmetric encryption

`aes_generate_key` and `aes_generate_iv` create a fresh AES-256 key
and initialisation vector; `aes_encrypt` seals a message and
`aes_decrypt` opens it. AES-GCM is authenticated encryption: if the
ciphertext was altered, or the key or IV is wrong, `aes_decrypt`
returns `""` rather than damaged plaintext. Generate a fresh IV for
every message and keep the key somewhere safe — key custody is your
program's responsibility, and `crypt_rand_key` is there when you
need raw key material.

## Signatures and key agreement

`ed25519_generate` returns an `Ed25519Key` forge with `public_hex`
and `private_hex` fields; `ed25519_sign` signs with the private half
and `ed25519_verify` checks a signature against the public half,
returning `false` for anything invalid. This is the same scheme the
ecosystem uses to sign packages for the Spore registry. RSA is
available through `rsa_generate`, `rsa_encrypt`, `rsa_decrypt`,
`rsa_sign` and `rsa_verify` with PEM-encoded keys, for talking to
systems that expect it. `x25519_generate` and
`x25519_shared_secret` perform Diffie–Hellman key agreement: two
parties exchange public halves and each derives the same shared
secret, which then keys the symmetric layer above.

## Randomness and identifiers

`crypt_rand_bytes` returns secure random bytes as hex,
`crypt_rand_int` a secure random integer in a range, and
`crypt_rand_token` a URL-safe token of a chosen byte length — the
right tools for session ids and reset links, where the seeded `math`
generator would be predictable. `crypt_uuid` mints a random UUID and
`crypt_uuid_v7` a time-ordered one, whose text form sorts in
creation order.

## Encodings

`base64_encode`/`base64_decode`, the URL-safe
`base64_url_encode`/`base64_url_decode`, `hex_encode`/`hex_decode`
and `base32_encode` convert between bytes and text in the alphabets
other systems expect.

```xphage
{{#include ../../examples/49-crypt-more.xp}}
```

```text
hmac: 6e9ef29b75fffc5b7abae527d58fdadb2fe42e7219011976917343065f58ed4a
signature verifies? true
tampered verifies? false
shared secrets agree? true
hex round-trip: xphage
base64url round-trip: hello?
token length: 22
uuid shape: 36 chars
```

## Reference

| Group | Pulses |
|---|---|
| Hash | `hash_sha256`, `hash_sha512`, `hash_sha1`, `hash_md5`, `hash_hmac_sha256`, `hash_file_sha256` |
| Symmetric | `aes_generate_key`, `aes_generate_iv`, `aes_encrypt`, `aes_decrypt`, `crypt_rand_key` |
| Signatures | `ed25519_generate`, `ed25519_sign`, `ed25519_verify`, `rsa_generate`, `rsa_encrypt`, `rsa_decrypt`, `rsa_sign`, `rsa_verify` |
| Key agreement | `x25519_generate`, `x25519_shared_secret` |
| Random and ids | `crypt_rand_bytes`, `crypt_rand_int`, `crypt_rand_token`, `crypt_uuid`, `crypt_uuid_v7` |
| Encoding | `base64_encode`, `base64_decode`, `base64_url_encode`, `base64_url_decode`, `hex_encode`, `hex_decode`, `base32_encode` |
