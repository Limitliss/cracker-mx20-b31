require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesRefundTest < Minitest::Test
  def test_rounds_pro_rata_amount_to_nearest_cent_with_halves_up
    assert_equal 67, Fees.refund(100, 2, 3)
    assert_equal 33, Fees.refund(100, 1, 3)
    assert_equal 51, Fees.refund(101, 1, 2)
  end

  def test_unused_term_boundaries
    assert_equal 0, Fees.refund(100, 0, 3)
    assert_equal 100, Fees.refund(100, 3, 3)
    assert_equal 0, Fees.refund(0, 2, 3)
  end

  def test_large_totals_retain_exact_integer_precision
    total = 10**20 + 1
    assert_equal (total + 1) / 2, Fees.refund(total, 1, 2)
  end
end
