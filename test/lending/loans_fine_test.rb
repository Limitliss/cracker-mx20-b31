require 'minitest/autorun'
require_relative '../../lending/loans'

class LoansFineTest < Minitest::Test
  def test_fine_is_capped_at_five_hundred_cents
    assert_equal 495, Loans.fine(10, 45)
    assert_equal 500, Loans.fine(10, 46)
    assert_equal 500, Loans.fine(10, 1000)
  end

  def test_grace_period_and_daily_rate
    assert_equal 0, Loans.fine(10, 9)
    assert_equal 0, Loans.fine(10, 10)
    assert_equal 0, Loans.fine(10, 11)
    assert_equal 0, Loans.fine(10, 12)
    assert_equal 15, Loans.fine(10, 13)
    assert_equal 30, Loans.fine(10, 14)
  end
end
