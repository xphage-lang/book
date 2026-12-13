# Networking

The `net` module provides TCP and UDP sockets, an HTTP client and
server, and TLS/HTTPS with certificate verification on by default.
Every fallible call returns `Result<_, IoError>` with the network
kinds from [Files and I/O](files-and-i-o.md) — connection refused,
timed out, host not found, connection closed, TLS. Payloads are
binary-safe: embedded NUL bytes round-trip whole, on sockets and in
HTTP bodies alike.

## TCP

`tcp_listen(host, port)` binds a `TcpListener` — port `0` asks the
kernel for a free ephemeral port, which `tcp_listener_port` reports.
`tcp_accept` waits for a connection and hands back a `TcpStream`;
`tcp_connect` is the client side. Streams send with `tcp_send` or
`tcp_send_all` (which loops until every byte is out), receive with
`tcp_recv` or `tcp_recv_exact`, and report their ends with
`tcp_local_addr` and `tcp_peer_addr`. `tcp_set_timeout` bounds how
long a receive may wait, and `tcp_close`/`tcp_listener_close` release
the socket.

```xphage
{{#include ../../examples/18-net-tcp-loopback.xp}}
```

## UDP

`udp_bind` creates a receiving `UdpSocket` and `udp_socket` an
unbound one for sending. `udp_send_to` addresses each datagram
individually; `udp_recv_from` returns a `UdpPacket` carrying the
`data` and the sender's `from_addr`. `udp_local_port`,
`udp_set_timeout` and `udp_close` complete the set. `dns_resolve`
turns a host name into an address when you need one explicitly.

## Waiting without blocking: readiness

Sockets can be switched to non-blocking mode —
`tcp_set_nonblocking`, `tcp_listener_set_nonblocking`,
`udp_set_nonblocking` — and then waited on with `tcp_wait`,
`tcp_listener_wait` and `udp_wait`, each with a timeout. A receive
that would block answers a `timed_out` error instead of parking the
task, so one task can multiplex several connections by polling their
readiness, while *Concurrency* covers the thread-per-connection
style.

## HTTP client

The quick path is `http_get(host, port, path)`, which returns the
response body. The full client — `http_request_full` and the
`http_post`, `http_put`, `http_patch` and `http_delete` shortcuts —
takes a method, headers and a body and returns an `HttpResponse`
forge with `status`, `headers` and `body`. Chunked transfer encoding
is decoded for you, `http_header` reads one header by name,
`http_status_text` names a status code, and
`http_request_follow` follows redirects up to a limit you set.
`url_parse` takes a URL apart into `scheme`, `host`, `port` and
`path`, and `http_get_url` fetches one directly.

## HTTP server

`http_server_listen` binds an `HttpServer`; `http_server_port`
reports its port; `http_server_accept` waits for a request and
returns an exchange carrying the parsed `HttpRequest` — `method`,
`path`, `query`, `headers`, `body`, with `http_query_param` and
`http_request_header` for the common lookups. Respond with
`http_respond`, or the `http_respond_text` and `http_respond_json`
shortcuts. `http_server_serve_concurrent` serves connections one OS
task per exchange through a handler pulse you supply. The message
pulses `http_build_request`, `http_parse_request` and
`http_parse_response` work on raw text, which makes them easy to
test without a network:

```xphage
{{#include ../../examples/17-net-http.xp}}
```

```xphage
{{#include ../../examples/48-net-more.xp}}
```

```text
scheme https host example.com port 8443 path /docs?page=2
parsed request GET /
status 200 (OK) body hello
sent 4 bytes
received ping
```

## Keep-alive connections and cookies

Opening a fresh connection per request is wasteful when a client
talks to one server repeatedly. `http_connect(host, port)` (and
`https_connect` for TLS) opens a persistent `HttpConnection`;
`http_connection_get` and `http_connection_request` send requests
over it, framed by Content-Length or chunked encoding — never by
waiting for the connection to close — and any bytes that arrive
early for the next response are buffered, not lost. If the server
has closed its side, reusing the connection reports a
`connection_closed` error instead of silently reconnecting, and
`http_connection_close` ends the connection cleanly. The server
side answers on a kept-alive connection with
`http_respond_keep_alive`.

Cookies ride on the same connection. A `CookieJar` stores the
`Set-Cookie` headers a response carries and sends the matching
`Cookie` header on later requests, following the RFC 6265
domain, path, secure and expiry rules. The pieces are public for
programs that manage cookies themselves: `cookie_jar_new`,
`cookie_parse`, `cookie_jar_store`, `cookie_header` and
`cookie_jar_len`, plus `http_set_cookie_header` on the server
side.

## WebSocket

`net` speaks WebSocket (RFC 6455) as client and server.
`ws_connect(host, port, path)` opens a connection — `wss_connect`
adds TLS — and `ws_server_accept` upgrades an HTTP server
connection, handing back the request path and the connection.
`ws_send_text` and `ws_send_binary` send messages, `ws_recv`
receives them (fragmented messages are reassembled, a ping is
answered with a pong automatically), `ws_ping` probes the peer,
and `ws_close` performs the close handshake. Protocol violations
— unmasked client frames, masked server frames, bad opcodes,
oversized control frames — arrive as errors, never as corrupt
messages. Messages up to 64 MiB are supported.

```xphage
{{#include ../../examples/51-net-websocket.xp}}
```

```text
echo: hello
server saw opcode 8
```

Opcode 8 is the close frame the client sent with `ws_close`.

## TLS and HTTPS

TLS is provided by OpenSSL, loaded at runtime; `tls_available`
reports whether it is present. `tls_connect` opens a verified
connection — certificate chain, SNI and hostname are all checked —
`tls_connect_ca` verifies against a CA file you supply, and
`tls_connect_insecure` is the explicit opt-in for development
against self-signed certificates. `tls_accept` terminates TLS on a
listener with a certificate and key file, and `tls_read`,
`tls_write`, `tls_write_all` and `tls_close` mirror the TCP stream
pulses. On top of that sit the HTTPS forms of the client and server:
`https_get`, `https_post`, `https_request_full`,
`https_request_ca`, `https_request_insecure`, `https_get_url`,
`https_server_accept`, `https_read_request` and the
`https_respond` family.

## Reference

| Group | Pulses |
|---|---|
| TCP | `tcp_connect`, `tcp_listen`, `tcp_listener_port`, `tcp_accept`, `tcp_local_addr`, `tcp_peer_addr`, `tcp_send`, `tcp_send_all`, `tcp_recv`, `tcp_recv_exact`, `tcp_set_timeout`, `tcp_close`, `tcp_listener_close` |
| UDP and DNS | `udp_socket`, `udp_bind`, `udp_local_port`, `udp_send_to`, `udp_recv_from`, `udp_set_timeout`, `udp_close`, `dns_resolve` |
| Readiness | `tcp_set_nonblocking`, `tcp_wait`, `tcp_listener_set_nonblocking`, `tcp_listener_wait`, `udp_set_nonblocking`, `udp_wait` |
| HTTP client | `http_get`, `http_request`, `http_request_full`, `http_post`, `http_put`, `http_patch`, `http_delete`, `http_request_follow`, `http_get_url`, `url_parse`, `http_header`, `http_status_text`, `http_url_decode` |
| HTTP server | `http_server_listen`, `http_server_port`, `http_server_accept`, `http_server_close`, `http_server_serve_concurrent`, `http_respond`, `http_respond_text`, `http_respond_json`, `http_query_param`, `http_request_header` |
| HTTP messages | `http_build_request`, `http_parse_request`, `http_read_request`, `http_write_request`, `http_write_request_full`, `http_parse_response`, `http_read_response` |
| Keep-alive and cookies | `http_connect`, `https_connect`, `https_connect_ca`, `http_connection_get`, `http_connection_request`, `http_connection_close`, `http_respond_keep_alive`, `cookie_jar_new`, `cookie_parse`, `cookie_jar_store`, `cookie_header`, `cookie_jar_len`, `http_set_cookie_header` |
| WebSocket | `ws_connect`, `wss_connect`, `wss_connect_ca`, `ws_server_accept`, `wss_server_accept`, `ws_send_text`, `ws_send_binary`, `ws_ping`, `ws_recv`, `ws_close`, `ws_is_closed` |
| TLS and HTTPS | `tls_available`, `tls_connect`, `tls_connect_ca`, `tls_connect_insecure`, `tls_accept`, `tls_read`, `tls_write`, `tls_write_all`, `tls_close`, `https_get`, `https_post`, `https_request_full`, `https_request_ca`, `https_request_insecure`, `https_get_url`, `https_server_accept`, `https_read_request`, `https_respond`, `https_respond_text`, `https_respond_json` |
