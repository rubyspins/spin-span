# SpinSpan

`90.days.ago` without a monkey patch. Runs on CRuby and compiles to a native binary with
[Spinel](https://github.com/matz/spinel). No dependencies.

```ruby
require "spin_span"

class Report
  include SpinSpan

  def since = about(90).days.ago   # => a Time
end

SpinSpan[90].days.ago              # the same, with nothing included
```

`include` adds two private methods, `about` and `exactly`. They do the same thing: pick
the one that reads best. Include it in the classes that use it, because at the top level
it reaches every object.

## Methods

```ruby
about(14).days.to_i                  # => 1209600
exactly(1.5).seconds.to_f            # => 1.5
about(15).minutes.to_ms              # => 900000
about(1).hour.and(30).minutes.to_i   # => 5400
about(2).hours.from_now              # => a Time
about(90).days.before(now)           # from a fixed time, for tests
about(1).week.after(now)
about(1).hour * 3                    # => a span of 3 hours
about(2).hours > about(90).minutes   # => true
about(2).minutes == 120              # => true
about(200).minutes.in_words          # => "3 hours"
SpinSpan.between(post.created_at, Time.now).in_words # => "2 days"
```

- Units, singular or plural: `seconds`, `minutes`, `hours`, `days`, `weeks`, `months`,
  `years`. A month is 30 days and a year 365, so use `Date#<<` for calendar dates.
- Units, `and` and `*` return a span. `ago`, `from_now`, `before` and `after` return a Time.
  `to_i` and `to_f` return seconds, `to_ms` whole milliseconds. For a clock in
  milliseconds, write `now_ms - about(1).day.to_ms`: `before` and `after` add seconds.
- Spans compare with each other and with seconds, so `sort`, `max`, `between?` and
  `clamp` work.
- `in_words` names the largest unit that fits and drops the rest, without a sign. Write
  `"#{span.in_words} ago"` yourself, or translate `span.count` and `span.unit` (`"hour"`).
- A number with no unit counts as seconds. Numeric strings work: `about("3").days`.

## Development

`./bin/verify` runs the test on CRuby and Spinel and checks the gem installs and loads
both ways. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Credits

The API comes from Konstantin Haase's [unpatched](https://github.com/rkh/unpatched).

## License

MIT. See [LICENSE](LICENSE).
