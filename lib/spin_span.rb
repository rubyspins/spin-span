# frozen_string_literal: true

require_relative "spin_span/span"

# Time spans without a monkey patch, after Konstantin Haase's unpatched.
#
#   include SpinSpan
#   about(90).days.ago
#   about(1).month.and(4).days.ago
#
# Or, with nothing included: SpinSpan[90].days.ago
module SpinSpan
  VERSION = "0.1.1"

  @init_count = (@init_count || 0) + 1

  def self.init_count = @init_count

  def self.[](value) = Span.new(value)

  # The span from one Time to another, negative when to comes first.
  def self.between(from, to) = Span.new(to - from)

  private

  def about(value) = Span.new(value)
  def exactly(value) = Span.new(value)
end
