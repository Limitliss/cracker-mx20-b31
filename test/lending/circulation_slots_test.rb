require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationSlotsTest < Minitest::Test
  def test_remaining_slots_never_become_negative_or_reappear_over_limit
    assert_equal 4, Circulation.slots(5, 1)
    assert_equal 0, Circulation.slots(5, 5)
    assert_equal 0, Circulation.slots(5, 6)
    assert_equal 0, Circulation.slots(0, 0)
    assert_equal 0, Circulation.slots(0, 2)
  end
end
