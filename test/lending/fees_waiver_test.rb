require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesWaiverTest < Minitest::Test
  def test_zero_charges_do_not_prevent_waiving_smallest_positive_charge
    charges = [0, 30, 10, 10].freeze
    assert_equal 40, Fees.waiver(charges)
    assert_equal [0, 30, 10, 10], charges
  end

  def test_empty_and_all_zero_charges
    assert_equal 0, Fees.waiver([])
    assert_equal 0, Fees.waiver([0, 0])
  end

  def test_waives_only_one_positive_charge
    assert_equal 0, Fees.waiver([25])
    assert_equal 50, Fees.waiver([25, 25, 25])
    assert_equal 40, Fees.waiver([30, 10, 10])
  end
end
