require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationRepeatBorrowersTest < Minitest::Test
  def test_includes_exactly_two_loans_once_in_ascending_order
    log = [9, 3, 9, 5, 3, 9, 1].freeze

    assert_equal [3, 9], Circulation.repeat_borrowers(log)
    assert_equal [9, 3, 9, 5, 3, 9, 1], log
  end

  def test_no_repeat_borrowers
    assert_equal [], Circulation.repeat_borrowers([])
    assert_equal [], Circulation.repeat_borrowers([9, 3, 1])
  end
end
