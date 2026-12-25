# Changelog

## 0.1.0 (2026-12-25)

First version: the time half of [unpatched](https://github.com/rkh/unpatched) 0.0.1,
rewritten to compile with Spinel.

- `about` and `exactly`, units from `seconds` to `years`, and `and` build a span.
- `ago`, `from_now`, `before` and `after` return a Time, `to_i` and `to_f` the seconds,
  `to_ms` whole milliseconds. Nothing is wrapped, so there are no `!` forms.
- `*` scales a span, and spans compare with each other and with seconds.
- RBS signatures in `sig/spin_span.rbs`, shipped in the gem.
