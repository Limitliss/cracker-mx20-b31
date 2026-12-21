require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationMissingTest < Minitest::Test
  def test_each_stock_entry_satisfies_only_one_request_in_order
    requests = [7, 2, 7, 2, 7, 9].freeze
    stock = [7, 2, 7].freeze
    assert_equal [2, 7, 9], Circulation.missing(requests, stock)
    assert_equal [7, 2, 7, 2, 7, 9], requests
    assert_equal [7, 2, 7], stock
  end

  def test_empty_inputs_and_surplus_stock
    assert_equal [3, 3], Circulation.missing([3, 3].freeze, [].freeze)
    assert_equal [], Circulation.missing([].freeze, [3].freeze)
    assert_equal [], Circulation.missing([3].freeze, [3, 3].freeze)
  end
end
