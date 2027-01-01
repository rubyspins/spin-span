# Changelog

## Unreleased

- `Span#ago_in_words` and `SpinSpan.time_ago` format past and future relative times in English, Japanese and Ukrainian (with weeks, `"just now"` under a minute, and `include_seconds: true` for seconds).
- `bin/strict` refuses new dynamic calls when the gem is compiled. The gem's behavior does not change.

## 0.2.1 (2026-12-31)

- The gem's files have no `# frozen_string_literal: true`: run Ruby with `--enable-frozen-string-literal` to freeze string literals, as Spinel does.

## 0.2.0 (2026-12-31)

- `in_words` puts a span into words: `about(200).minutes.in_words` is `"3 hours"`. `count` and `unit` give the parts, for
  translations. `SpinSpan.between(from, to)` is the span between two times.
- Needs Ruby 3.4 or later. Ruby 3.2 has reached the end of its life, and 3.3 does in March 2027.

## 0.1.1 (2026-12-28)

- The code is formatted with [spin-lint](https://github.com/rubyspins/spin-lint). The gem's behavior does not change.

## 0.1.0 (2026-12-25)

First version: the time half of [unpatched](https://github.com/rkh/unpatched) 0.0.1,
rewritten to compile with Spinel.

- `about` and `exactly`, units from `seconds` to `years`, and `and` build a span.
- `ago`, `from_now`, `before` and `after` return a Time, `to_i` and `to_f` the seconds,
  `to_ms` whole milliseconds. Nothing is wrapped, so there are no `!` forms.
- `*` scales a span, and spans compare with each other and with seconds.
- RBS signatures in `sig/spin_span.rbs`, shipped in the gem.
