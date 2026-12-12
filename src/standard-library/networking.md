# Networking

The `net` module provides TCP and UDP sockets, an HTTP client and
server, and TLS/HTTPS with verification on by default. Payloads
are binary-safe — embedded NUL bytes round-trip whole — and the
module also parses and fetches URLs (`url_parse`, `http_get_url`,
`https_get_url`), follows redirects (`http_request_follow`), and
serves connections concurrently, one OS task per exchange
(`http_server_serve_concurrent`, *Concurrency*):

```xphage
{{#include ../../examples/17-net-http.xp}}
```

A full TCP loopback exchange is ordinary `Result`-returning code:

```xphage
{{#include ../../examples/18-net-tcp-loopback.xp}}
```
