require 'minitest/autorun'
require_relative '../../lending/loans'

class LoansDeskDayTest < Minitest::Test
  def test_weekend_days_advance_to_monday
    [0, 7, 70].each do |week|
      assert_equal week + 7, Loans.desk_day(week + 5)
      assert_equal week + 7, Loans.desk_day(week + 6)
    end
  end

  def test_weekdays_remain_unchanged
    [0, 7, 70].each do |week|
      (0..4).each do |weekday|
        day = week + weekday
        assert_equal day, Loans.desk_day(day)
      end
    end
  end
end
