require 'minitest/autorun'
%w[billing inventory schedule tracking].each { |name| require_relative "../../parcel/#{name}" }

class ParcelSmokeTest < Minitest::Test
  def test_dispatch
    assert_equal 595, Billing.shipping(2400)
    assert_equal 2, Inventory.cartons(12, 10)
    assert_equal 60, Schedule.collection(55, 15)
    assert_equal '**1234', Tracking.mask('AB1234')
  end
end
