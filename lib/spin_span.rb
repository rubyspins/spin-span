# strict: true

require_relative "spin_span/relative_words"
require_relative "spin_span/span"

# Time spans without a monkey patch, after Konstantin Haase's unpatched.
#
#   include SpinSpan
#   about(90).days.ago
#   about(1).month.and(4).days.ago
#
# Or, with nothing included: SpinSpan[90].days.ago
module SpinSpan
  VERSION = "0.3.0"

  @init_count = (@init_count || 0) + 1

  def self.init_count = @init_count

  def self.[](value) = Span.new(value)

  # The span from one Time to another, negative when to comes first.
  def self.between(from, to) = Span.new(to - from)

  # How long ago time was, or how soon it comes, in English, Japanese or Ukrainian.
  # :reek:BooleanParameter
  def self.time_ago(time, now: Time.now, locale: "en", include_seconds: false) = between(time, now).ago_in_words(locale:, include_seconds:)

  private

  def about(value) = Span.new(value)
  def exactly(value) = Span.new(value)
end
