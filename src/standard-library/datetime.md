# Dates and times

The `datetime` module works with UTC instants and durations. A
`DateTime` forge carries its civil fields — `year`, `month`, `day`,
`hour`, `minute`, `second`, `millisecond` — together with
`epoch_ms`, the Unix timestamp in milliseconds, and the two always
agree. Construction is validated: a date that does not exist is a
`Result` error, never a silent rollover into the next month. These
are wall-clock instants — moments on the calendar. To measure how
long something takes, or to set a deadline that a clock change
cannot move, use the monotonic `clock` module instead
([Clock](clock.md)).

## Creating an instant

`datetime_now_utc` reads the current instant from the system clock.
`datetime_from_epoch_ms` and `datetime_from_epoch_seconds` build one
from a timestamp. `datetime_date` builds midnight UTC on a given
date and `datetime_new` takes the full field list; both validate,
so `datetime_date(2023, 2, 29)` is an error because 2023 is not a
leap year. `datetime_parse_iso8601` reads text: a date, an optional
`T` or space separated time with fractional seconds, and `Z` or a
fixed offset such as `+06:00`. Whatever offset the text carries, the
result is the UTC instant it denotes.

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

## Formatting

`datetime_format_iso8601` renders the canonical UTC form, and
`datetime_format_offset` renders the same instant at a fixed offset
from UTC, given in minutes — `360` for `+06:00`. For human-facing
text, `datetime_format` takes strftime-style tokens: `%Y %m %d` for
the date, `%H %M %S %f` for the time, `%j` for the day of the year,
`%A`/`%a` and `%B`/`%b` for weekday and month names, `%p` and `%I`
for twelve-hour time, and `%%` for a literal percent sign. It returns
a `Result`, so an unknown token is reported rather than printed.

## Calendar questions

`datetime_weekday` numbers the day of the week and
`datetime_weekday_name` names it; `datetime_month_name` names the
month; `datetime_day_of_year` counts from 1 January.
`datetime_is_leap_year` and `datetime_days_in_month` answer the
calendar's own questions.

## Arithmetic with durations

A `Duration` is a signed millisecond count with constructors
`duration_ms`, `duration_seconds`, `duration_minutes`,
`duration_hours` and `duration_days`. Durations add, subtract and
negate (`duration_add`, `duration_sub`, `duration_negate`), report
their totals (`duration_total_seconds` and friends), and format for
people with `duration_format` — `1d 2h 3m 4s` style text for
deadlines and elapsed-time reporting. `datetime_add` moves an
instant by a duration, with `datetime_add_ms`,
`datetime_add_seconds` and `datetime_add_days` as shortcuts;
`datetime_diff` measures the gap between two instants as a
`Duration`, and `datetime_compare` orders them.

```xphage
{{#include ../../examples/47-datetime-more.xp}}
```

```text
in UTC: 2024-04-05T06:34:56.000Z
at +06:00: 2024-04-05T12:34:56.000+06:00
a week later: 2024-04-12T06:34:56.000Z
gap: 7d (7 days)
fields: 2024-4-5 April
2023-02-29 rejected: datetime_new: day 29 does not exist in 2023-2
leap 2024? true, Feb 2024 has 29 days
epoch: 1970-01-01T00:00:00.000Z (Thursday)
```

## Reference

| Group | Pulses |
|---|---|
| Create | `datetime_now_utc`, `datetime_from_epoch_ms`, `datetime_from_epoch_seconds`, `datetime_date`, `datetime_new`, `datetime_parse_iso8601` |
| Format | `datetime_format_iso8601`, `datetime_format_offset`, `datetime_format` |
| Calendar | `datetime_weekday`, `datetime_weekday_name`, `datetime_month_name`, `datetime_day_of_year`, `datetime_is_leap_year`, `datetime_days_in_month` |
| Arithmetic | `datetime_add`, `datetime_add_ms`, `datetime_add_seconds`, `datetime_add_days`, `datetime_diff`, `datetime_compare` |
| Durations | `duration_ms`, `duration_seconds`, `duration_minutes`, `duration_hours`, `duration_days`, `duration_add`, `duration_sub`, `duration_negate`, `duration_total_seconds`, `duration_total_minutes`, `duration_total_hours`, `duration_total_days`, `duration_format` |
