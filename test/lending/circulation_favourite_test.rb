require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationFavouriteTest < Minitest::Test
  def test_ties_choose_smallest_numeric_id_regardless_of_log_order
    assert_equal [2, 2], Circulation.favourite([10, 2, 10, 2])
    assert_equal [2, 2], Circulation.favourite([2, 10, 2, 10])
  end

  def test_frequency_takes_priority_over_id_and_log_is_unchanged
    log = [2, 10, 10]
    assert_equal [10, 2], Circulation.favourite(log)
    assert_equal [2, 10, 10], log
  end

  def test_empty_and_single_entry_logs
    assert_nil Circulation.favourite([])
    assert_equal [0, 1], Circulation.favourite([0])
  end
end
