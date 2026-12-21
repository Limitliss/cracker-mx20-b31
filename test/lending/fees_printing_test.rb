require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesPrintingTest < Minitest::Test
  def test_first_twenty_sheets_keep_their_rate_above_the_threshold
    assert_equal 206, Fees.printing(21)
    assert_equal 260, Fees.printing(30)
  end

  def test_zero_and_first_tier_boundaries
    assert_equal 0, Fees.printing(0)
    assert_equal 10, Fees.printing(1)
    assert_equal 190, Fees.printing(19)
    assert_equal 200, Fees.printing(20)
  end
end
