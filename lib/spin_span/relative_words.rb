# strict: true

module SpinSpan
  # CLDR-shaped relative time phrases and plural rules for English, Japanese and Ukrainian.
  # Kept in its own file so spin-i18n can replace the lookup later without changing the public API.
  module RelativeWords
    NOW = {
      "en" => "just now",
      "ja" => "たった今",
      "uk" => "щойно"
    }.freeze

    EN = {
      "second.past.one" => "%{count} second ago",
      "second.past.other" => "%{count} seconds ago",
      "second.future.one" => "in %{count} second",
      "second.future.other" => "in %{count} seconds",
      "minute.past.one" => "%{count} minute ago",
      "minute.past.other" => "%{count} minutes ago",
      "minute.future.one" => "in %{count} minute",
      "minute.future.other" => "in %{count} minutes",
      "hour.past.one" => "%{count} hour ago",
      "hour.past.other" => "%{count} hours ago",
      "hour.future.one" => "in %{count} hour",
      "hour.future.other" => "in %{count} hours",
      "day.past.one" => "%{count} day ago",
      "day.past.other" => "%{count} days ago",
      "day.future.one" => "in %{count} day",
      "day.future.other" => "in %{count} days",
      "month.past.one" => "%{count} month ago",
      "month.past.other" => "%{count} months ago",
      "month.future.one" => "in %{count} month",
      "month.future.other" => "in %{count} months",
      "year.past.one" => "%{count} year ago",
      "year.past.other" => "%{count} years ago",
      "year.future.one" => "in %{count} year",
      "year.future.other" => "in %{count} years"
    }.freeze

    JA = {
      "second.past.other" => "%{count}秒前",
      "second.future.other" => "%{count}秒後",
      "minute.past.other" => "%{count}分前",
      "minute.future.other" => "%{count}分後",
      "hour.past.other" => "%{count}時間前",
      "hour.future.other" => "%{count}時間後",
      "day.past.other" => "%{count}日前",
      "day.future.other" => "%{count}日後",
      "month.past.other" => "%{count}か月前",
      "month.future.other" => "%{count}か月後",
      "year.past.other" => "%{count}年前",
      "year.future.other" => "%{count}年後"
    }.freeze

    UK = {
      "second.past.one" => "%{count} секунду тому",
      "second.past.few" => "%{count} секунди тому",
      "second.past.many" => "%{count} секунд тому",
      "second.future.one" => "через %{count} секунду",
      "second.future.few" => "через %{count} секунди",
      "second.future.many" => "через %{count} секунд",
      "minute.past.one" => "%{count} хвилину тому",
      "minute.past.few" => "%{count} хвилини тому",
      "minute.past.many" => "%{count} хвилин тому",
      "minute.future.one" => "через %{count} хвилину",
      "minute.future.few" => "через %{count} хвилини",
      "minute.future.many" => "через %{count} хвилин",
      "hour.past.one" => "%{count} годину тому",
      "hour.past.few" => "%{count} години тому",
      "hour.past.many" => "%{count} годин тому",
      "hour.future.one" => "через %{count} годину",
      "hour.future.few" => "через %{count} години",
      "hour.future.many" => "через %{count} годин",
      "day.past.one" => "%{count} день тому",
      "day.past.few" => "%{count} дні тому",
      "day.past.many" => "%{count} днів тому",
      "day.future.one" => "через %{count} день",
      "day.future.few" => "через %{count} дні",
      "day.future.many" => "через %{count} днів",
      "month.past.one" => "%{count} місяць тому",
      "month.past.few" => "%{count} місяці тому",
      "month.past.many" => "%{count} місяців тому",
      "month.future.one" => "через %{count} місяць",
      "month.future.few" => "через %{count} місяці",
      "month.future.many" => "через %{count} місяців",
      "year.past.one" => "%{count} рік тому",
      "year.past.few" => "%{count} роки тому",
      "year.past.many" => "%{count} років тому",
      "year.future.one" => "через %{count} рік",
      "year.future.few" => "через %{count} роки",
      "year.future.many" => "через %{count} років"
    }.freeze

    # The language these words have for a locale such as "uk-UA": "en" when they have none.
    def self.language_of(locale)
      language = locale.downcase.split(/[-_]/, 2).first.to_s
      NOW.key?(language) ? language : "en"
    end

    def self.just_now(language) = NOW.fetch(language)

    # count is a whole number, 0 or more.
    def self.format(unit, count, direction, language)
      phrase = phrases_for(language).fetch("#{unit}.#{direction}.#{plural_category(language, count)}")
      phrase.sub("%{count}", count.to_s)
    end

    def self.phrases_for(language)
      case language
      when "ja" then JA
      when "uk" then UK
      else EN
      end
    end
    private_class_method :phrases_for

    def self.plural_category(language, count)
      case language
      when "ja" then "other"
      when "uk" then ukrainian_plural(count)
      else count == 1 ? "one" : "other"
      end
    end
    private_class_method :plural_category

    def self.ukrainian_plural(count)
      mod10 = count % 10
      mod100 = count % 100
      return "one" if mod10 == 1 && mod100 != 11
      return "few" if mod10 >= 2 && mod10 <= 4 && (mod100 < 12 || mod100 > 14)

      "many"
    end
    private_class_method :ukrainian_plural
  end
end
