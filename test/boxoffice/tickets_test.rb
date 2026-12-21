require 'minitest/autorun'
require_relative '../../boxoffice/tickets'

class TicketsTest < Minitest::Test
  def test_included_tax_extracts_tax_from_gross_and_rounds_down
    assert_equal 200, Tickets.included_tax(1200, 20)
    assert_equal 16, Tickets.included_tax(101, 20)
    assert_equal 200, Tickets.included_tax(1000, 25)
    assert_equal 0, Tickets.included_tax(1000, 0)
    assert_equal 0, Tickets.included_tax(0, 20)
  end

  def test_store_credit_cannot_pay_for_delivery
    { 0 => 1250, 400 => 850, 1000 => 250, 1100 => 250, 1500 => 250 }.each do |credit, cash|
      assert_equal cash, Tickets.cash_due(1000, 250, credit), "credit #{credit}"
    end
    assert_equal 250, Tickets.cash_due(0, 250, 500)
  end

  def test_senior_admission_starts_at_65_and_rounds_down
    assert_equal 101, Tickets.admission(64, 101)
    assert_equal 50, Tickets.admission(65, 101)
    assert_equal 50, Tickets.admission(66, 101)
  end

  def test_booking_fee_rounds_up_and_caps_the_fee
    { 0 => 0, 1 => 1, 24 => 1, 25 => 1, 26 => 2,
      8725 => 349, 8726 => 350, 8750 => 350, 10000 => 350 }.each do |total, fee|
      assert_equal fee, Tickets.booking_fee(total), "total #{total}"
    end
  end

  def test_bundle_gives_one_free_seat_per_complete_group_of_three
    [0, 1, 2, 2, 3, 4, 4, 5, 6, 6].each_with_index do |paid, quantity|
      assert_equal paid * 125, Tickets.bundle(quantity, 125), "quantity #{quantity}"
    end
  end
end
