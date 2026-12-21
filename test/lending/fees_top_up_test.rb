require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesTopUpTest < Minitest::Test
  def test_exact_pack_shortfalls_do_not_buy_an_extra_pack
    assert_equal 200, Fees.top_up(25, 0)
    assert_equal 400, Fees.top_up(60, 10)
  end

  def test_partial_packs_round_up
    assert_equal 200, Fees.top_up(11, 10)
    assert_equal 200, Fees.top_up(24, 0)
    assert_equal 400, Fees.top_up(26, 0)
  end

  def test_sufficient_credit_costs_nothing
    assert_equal 0, Fees.top_up(0, 0)
    assert_equal 0, Fees.top_up(25, 25)
    assert_equal 0, Fees.top_up(25, 30)
  end
end
