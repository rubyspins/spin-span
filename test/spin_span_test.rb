require "spin_span"

include SpinSpan

class Report
  include SpinSpan

  def since(now) = about(90).days.before(now)
end

def error(label)
  yield
  puts "#{label}=missed"
rescue TypeError, ArgumentError => e
  puts "#{label}=#{e.class}"
end

def show(time) = time.strftime("%F %T")

puts "version=#{SpinSpan::VERSION}"
puts "init_count=#{SpinSpan.init_count}"

one = [about(1).second, about(1).minute, about(1).hour, about(1).day, about(1).week, about(1).month, about(1).year]
two = [exactly(2).seconds, exactly(2).minutes, exactly(2).hours, exactly(2).days, exactly(2).weeks, exactly(2).months, exactly(2).years]
puts "units=#{one.map(&:to_i).inspect}"
puts "plurals=#{two.map(&:to_i).inspect}"
puts "no_unit=#{about(90).to_i}"
puts "float=#{exactly(1.5).minutes.to_f} #{exactly(1.5).seconds.to_f} #{exactly(1.5).seconds.to_i}"
puts "ms=#{about(30).days.to_ms} #{exactly(1.5).seconds.to_ms} #{exactly(0.0015).seconds.to_ms} #{about(-1).minute.to_ms}"
puts "strings=#{about("3").days.to_i} #{about("010").to_i} #{about("1.5").minutes.to_f}"
puts "negative=#{about(-1).minute.to_i}"
puts "shown=#{about(1).minute}"

puts "and=#{about(10).minutes.and(1).second.to_i}"
puts "chain=#{about(1).hour.and(30).minutes.and(5).seconds.to_i}"
puts "and_span=#{about(1).hour.and(about(30).minutes).to_i}"
puts "and_no_unit=#{about(1).minute.and(5).to_i}"

puts "equal=#{about(60).minutes == about(1).hour} #{about(2).minutes == 120} #{about(2).minutes == about(1).minute}"
puts "not_equal=#{about(2).minutes == "120"} #{about(2).minutes.nil?}"
puts "compare=#{about(2).hours > about(90).minutes} #{about(2).hours < 7200} #{about(2).hours <= 7200} #{about(1).day >= about(2).days}"
puts "between=#{about(5).minutes.between?(about(1).minute, about(1).hour)} #{about(2).days.clamp(about(1).hour, about(1).day).to_i}"
puts "sort=#{[about(1).hour, about(1).minute, about(1).day].sort.map(&:to_i).inspect} #{[about(1).hour, about(2).hours].max.to_i}"
puts "times=#{(about(1).hour * 3).to_i} #{(about(1).hour * 1.5).to_f} #{(about(1).hour.and(30).minutes * 2).to_i}"

now = Time.utc(2026, 12, 25, 12, 0, 0)
puts "before=#{show(about(90).days.before(now))}"
puts "after=#{show(about(1).week.after(now))}"
puts "month_and_days=#{show(about(1).month.and(4).days.before(now))}"
puts "no_unit_before=#{show(about(1).minute.and(5).before(now))}"
puts "in_class=#{show(Report.new.since(now))}"
puts "ago=#{(Time.now - about(90).days.ago - 90 * 86_400).abs < 5}"
puts "from_now=#{(about(2).hours.from_now - Time.now - 7200).abs < 5}"
recent = (SpinSpan[2].days.ago..)
puts "range=#{recent.cover?(Time.now)} #{recent.cover?(about(3).days.ago)}"

def words(seconds) = "#{seconds}: #{about(seconds).in_words}"

[0, 1, 59, 60, 119, 120, 3599, 3600, 86_399, 86_400, 86_400 * 29, 86_400 * 30, 86_400 * 364, 86_400 * 365, 86_400 * 800].each do |seconds|
  puts words(seconds)
end
puts "words_negative=#{about(-3).hours.in_words} float=#{exactly(1.5).hours.in_words}"
puts "parts=#{about(3).hours.count} #{about(3).hours.unit}"
puts "span_between=#{SpinSpan.between(now - 7200, now).in_words} #{SpinSpan.between(now, now - 90).to_i}"

error("not_a_number") { about("soon") }
error("nil") { about(nil) }
error("and_nil") { about(1).day.and(nil) }
error("compare_text") { about(1).day > "soon" }
error("time") { about(now) }
