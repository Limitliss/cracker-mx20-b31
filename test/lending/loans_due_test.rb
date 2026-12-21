require 'minitest/autorun'
require_relative '../../lending/loans'

class LoansDueTest < Minitest::Test
  def test_checkout_day_counts_as_the_first_day
    assert_equal 10, Loans.due(10, 1)
    assert_equal 16, Loans.due(10, 7)
    assert_equal 0, Loans.due(0, 1)
    assert_equal 29, Loans.due(0, 30)
  end
end
