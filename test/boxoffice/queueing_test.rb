require 'minitest/autorun'
require_relative '../../boxoffice/queueing'

class QueueingTest < Minitest::Test
  def test_alternate_keeps_leftovers_from_either_line_without_mutation
    a = ['Jo', 'Lou'].freeze
    b = ['Sam', 'Pat', 'Kim'].freeze
    assert_equal ['Jo', 'Sam', 'Lou', 'Pat', 'Kim'], Queueing.alternate(a, b)
    assert_equal ['Sam', 'Jo', 'Pat', 'Lou', 'Kim'], Queueing.alternate(b, a)
    assert_equal ['Jo', 'Sam', 'Lou', 'Pat'], Queueing.alternate(a, b.first(2))
    assert_equal b, Queueing.alternate([], b)
    assert_equal a, Queueing.alternate(a, [])
    assert_equal [], Queueing.alternate([], [])
    assert_equal ['Jo', 'Lou'], a
    assert_equal ['Sam', 'Pat', 'Kim'], b
  end

  def test_rotate_moves_front_entries_to_back_for_positive_steps
    queue = ['Jo', 'Lou', 'Sam'].freeze
    assert_equal ['Lou', 'Sam', 'Jo'], Queueing.rotate(queue, 1)
    assert_equal ['Sam', 'Jo', 'Lou'], Queueing.rotate(queue, -1)
    assert_equal ['Lou', 'Sam', 'Jo'], Queueing.rotate(queue, 4)
    assert_equal ['Sam', 'Jo', 'Lou'], Queueing.rotate(queue, -4)
    assert_equal queue, Queueing.rotate(queue, 0)
    assert_equal [], Queueing.rotate([], 4)
    assert_equal ['Jo', 'Lou', 'Sam'], queue
  end

  def test_cancel_removes_only_earliest_matching_request_without_mutation
    queue = ['Jo', 'Lou', 'Jo', 'Sam'].freeze
    assert_equal ['Lou', 'Jo', 'Sam'], Queueing.cancel(queue, 'Jo')
    assert_equal ['Jo', 'Jo', 'Sam'], Queueing.cancel(queue, 'Lou')
    assert_equal queue, Queueing.cancel(queue, 'Missing')
    assert_equal [], Queueing.cancel([], 'Jo')
    assert_equal ['Jo', 'Lou', 'Jo', 'Sam'], queue
  end

  def test_parties_stops_at_first_party_that_does_not_fit
    queue = [['Jo', 2], ['Lou', 4], ['Sam', 1]]
    original = queue.map(&:dup)
    assert_equal ['Jo'], Queueing.parties(queue, 3)
    assert_equal [], Queueing.parties(queue, 1)
    assert_equal ['Jo', 'Lou', 'Sam'], Queueing.parties(queue, 7)
    assert_equal [], Queueing.parties([], 3)
    assert_equal [], Queueing.parties(queue, 0)
    assert_equal original, queue
  end

  def test_admit_fills_seats_with_first_distinct_applicants
    applicants = ['Jo', 'Jo', 'Lou', 'Jo', 'Sam']
    original = applicants.dup
    assert_equal ['Jo', 'Lou'], Queueing.admit(applicants, 2)
    assert_equal ['Jo', 'Lou', 'Sam'], Queueing.admit(applicants, 10)
    assert_equal [], Queueing.admit(applicants, 0)
    assert_equal [], Queueing.admit([], 2)
    assert_equal original, applicants
  end
end
