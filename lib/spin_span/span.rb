module SpinSpan
  # A length of time in seconds. Units, `and` and `*` return another Span, `ago` and
  # friends a Time, `to_i` and `to_f` the seconds and `to_ms` the milliseconds. A number
  # with no unit counts as seconds.
  class Span
    include Comparable

    MINUTE = 60
    HOUR = 60 * MINUTE
    DAY = 24 * HOUR
    WEEK = 7 * DAY
    MONTH = 30 * DAY
    YEAR = 365 * DAY

    # base is what `and` adds value to, in seconds.
    def initialize(value, base = 0)
      @value = number(value)
      @base = base
    end

    def seconds = span(1)
    def minutes = span(MINUTE)
    def hours = span(HOUR)
    def days = span(DAY)
    def weeks = span(WEEK)
    def months = span(MONTH)
    def years = span(YEAR)

    alias second seconds
    alias minute minutes
    alias hour hours
    alias day days
    alias week weeks
    alias month months
    alias year years

    # Starts another amount to add: about(1).hour.and(30).minutes.
    def and(other)
      return Span.new(total + other.total) if other.is_a?(Span)

      Span.new(other, total)
    end

    def *(other) = Span.new(total * other)

    def before(time) = time - total
    def after(time) = time + total
    def ago = before(Time.now)
    def from_now = after(Time.now)

    def to_i = total.to_i
    def to_f = total.to_f

    # Whole milliseconds, for clocks that count in them.
    def to_ms = (total * 1000).round.to_i

    def to_s = total.to_s

    # The largest unit that fits, "second" to "year", and how many whole ones there are.
    # Weeks are left out: people say 14 days.
    def unit
      seconds = total.to_i.abs
      return "second" if seconds < MINUTE
      return "minute" if seconds < HOUR
      return "hour" if seconds < DAY
      return "day" if seconds < MONTH

      seconds < YEAR ? "month" : "year"
    end

    def count
      seconds = total.to_i.abs
      case unit
      when "second" then seconds
      when "minute" then seconds / MINUTE
      when "hour" then seconds / HOUR
      when "day" then seconds / DAY
      when "month" then seconds / MONTH
      else seconds / YEAR
      end
    end

    # "3 hours", without a sign.
    def in_words = "#{count} #{unit}#{"s" unless count == 1}"

    # "3 hours ago", "3時間前", "3 години тому", or "in 3 hours" for a negative span.
    # Under a minute is "just now" unless include_seconds is true.
    # :reek:BooleanParameter
    def ago_in_words(locale: "en", include_seconds: false)
      seconds = total.to_i
      abs = seconds.abs
      return RelativeWords.just_now(locale) if abs == 0 || (!include_seconds && abs < MINUTE)

      direction = seconds < 0 ? "future" : "past"
      name = relative_unit(abs)
      RelativeWords.format(name, relative_count(abs, name), direction, locale)
    end

    # Compares with a Span or a number of seconds. nil for anything else.
    def <=>(other)
      return total <=> other.total if other.is_a?(Span)

      other.is_a?(Integer) || other.is_a?(Float) ? total <=> other : nil
    end

    protected

    def total = @base + @value

    private

    def span(unit) = Span.new(@base + @value * unit)

    def relative_unit(seconds)
      return "second" if seconds < MINUTE
      return "minute" if seconds < HOUR
      return "hour" if seconds < DAY
      return "day" if seconds < WEEK
      return "week" if seconds < MONTH

      seconds < YEAR ? "month" : "year"
    end

    def relative_count(seconds, name)
      case name
      when "second" then seconds
      when "minute" then seconds / MINUTE
      when "hour" then seconds / HOUR
      when "day" then seconds / DAY
      when "week" then seconds / WEEK
      when "month"
        months = seconds / MONTH
        months > 11 ? 11 : months
      else seconds / YEAR
      end
    end

    # A String must hold a number: "3" or "1.5".
    def number(value)
      return value if value.is_a?(Integer) || value.is_a?(Float)
      raise TypeError, "expected a number, got #{value.inspect}" unless value.is_a?(String)

      value.match?(/\A\s*[-+]?\d+\s*\z/) ? value.to_i : Float(value)
    end
  end
end
