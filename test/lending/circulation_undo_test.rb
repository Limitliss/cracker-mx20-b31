require 'minitest/autorun'
require_relative '../../lending/circulation'

class CirculationUndoTest < Minitest::Test
  def test_removes_only_the_last_matching_scan_without_mutating_input
    log = [7, 2, 7, 3].freeze
    assert_equal [7, 2, 3], Circulation.undo(log, 7)
    assert_equal [7, 2, 7, 3], log
  end

  def test_absent_book_returns_an_unchanged_copy
    log = [1, 2].freeze
    result = Circulation.undo(log, 3)
    assert_equal log, result
    refute_same log, result
  end

  def test_empty_log_and_single_match
    assert_equal [], Circulation.undo([], 7)
    assert_equal [2], Circulation.undo([7, 2], 7)
  end
end
