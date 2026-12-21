require 'minitest/autorun'
require_relative '../../parcel/billing'

class ParcelBillingTest < Minitest::Test
  def test_refund_subtracts_fee_from_delivery_and_goods_before_clamping
    assert_equal 400, Billing.refund(1000, 200, 800)
    assert_equal 100, Billing.refund(1000, 200, 1100)
    assert_equal 0, Billing.refund(1000, 200, 1200)
    assert_equal 0, Billing.refund(1000, 200, 1300)
  end

  def test_split_assigns_remainder_to_first_payees
    assert_equal [4, 3, 3], Billing.split(10, 3)
    assert_equal [4, 4, 3], Billing.split(11, 3)
    assert_equal [3, 3, 3], Billing.split(9, 3)
    assert_equal [1, 1, 0], Billing.split(2, 3)
    assert_equal [0, 0, 0], Billing.split(0, 3)
    assert_equal [10], Billing.split(10, 1)
  end

  def test_handling_keeps_first_three_boxes_at_the_initial_rate
    assert_equal 450, Billing.handling(4)
    assert_equal 540, Billing.handling(5)
    assert_equal 360, Billing.handling(3)
    assert_equal 120, Billing.handling(1)
    assert_equal 0, Billing.handling(0)
  end

  def test_tax_rounds_half_cents_up
    assert_equal 0, Billing.tax(49, 100)
    assert_equal 1, Billing.tax(50, 100)
    assert_equal 1, Billing.tax(51, 100)
    assert_equal 2, Billing.tax(150, 100)
  end

  def test_shipping_is_waived_at_fifty_dollars
    assert_equal 595, Billing.shipping(4999)
    assert_equal 0, Billing.shipping(5000)
    assert_equal 0, Billing.shipping(5001)
  end
end
