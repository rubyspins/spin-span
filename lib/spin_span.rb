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
  VERSION = "0.1.0"

  @init_count = (@init_count || 0) + 1

  def self.init_count
    @init_count
  end

  def self.[](value)
    Span.new(value)
  end

  private

  def about(value) = Span.new(value)
  def exactly(value) = Span.new(value)
end
