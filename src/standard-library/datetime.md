# Dates and times

The `datetime` module works with UTC instants and durations. A
`DateTime` carries its civil fields — year through millisecond —
together with `epoch_ms`, the Unix timestamp in milliseconds, and
the two always agree. Construction is validated: a date that does
not exist is a `Result` error, never a silent rollover.

```xphage
{{#include ../../examples/38-datetime.xp}}
```

```text
2024-04-05T06:34:56.789Z
Friday day 96 of the year
2024-05-05T06:34:56.789Z
30d
Friday 05 April 2024
```

`datetime_parse_iso8601` accepts a date, an optional `T` or space
separated time with fractional seconds, and `Z` or a fixed offset
such as `+06:00`; the result is always the UTC instant.
`datetime_format_iso8601` renders it back exactly,
`datetime_format_offset` renders it at a fixed offset, and
`datetime_format` takes strftime-style tokens (`%Y %m %d %H %M %S
%f %j %A %a %B %b %p %I %%`). Weekday, day-of-year, leap years and
month lengths are one call each, and `Duration` values add,
subtract and format (`duration_format` gives `1d 2h 3m 4s` style
text) for deadlines and elapsed-time reporting.
`datetime_now_utc` reads the current instant from the system clock.
