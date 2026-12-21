require 'minitest/autorun'
require_relative '../../parcel/tracking'

class ParcelTrackingTest < Minitest::Test
  def test_carriers_preserves_missing_ids_and_request_order
    ids = ['missing', 'B', 'A', 'B', 'unknown']
    lookup = { 'A' => 'Alpha', 'B' => 'Beta' }

    assert_equal [nil, 'Beta', 'Alpha', 'Beta', nil], Tracking.carriers(ids, lookup)
    assert_equal [nil], Tracking.carriers(['missing'], {})
    assert_equal [], Tracking.carriers([], lookup)
    assert_equal ['missing', 'B', 'A', 'B', 'unknown'], ids
    assert_equal({ 'A' => 'Alpha', 'B' => 'Beta' }, lookup)
  end

  def test_page_returns_empty_array_past_the_end
    results = ['first', 'second', 'third']

    assert_equal ['first', 'second'], Tracking.page(results, 1, 2)
    assert_equal ['third'], Tracking.page(results, 2, 2)
    assert_equal [], Tracking.page(results, 3, 2)
    assert_equal [], Tracking.page([], 2, 2)
    assert_equal ['first', 'second', 'third'], results
  end

  def test_latest_prefers_last_input_among_scans_at_the_latest_timestamp
    scans = [[20, 'in transit'], [10, 'collected'], [20, 'delivered'], [15, 'sorted']]
    original = scans.map(&:dup)

    assert_equal 'delivered', Tracking.latest(scans)
    assert_equal original, scans
    assert_nil Tracking.latest([])
  end

  def test_history_collapses_only_consecutive_equal_statuses
    statuses = ['collected', 'collected', 'in transit', 'in transit', 'collected', 'delivered']
    original = statuses.dup

    assert_equal ['collected', 'in transit', 'collected', 'delivered'], Tracking.history(statuses)
    assert_equal original, statuses
    assert_equal [], Tracking.history([])
    assert_equal ['delivered'], Tracking.history(['delivered', 'delivered'])
  end

  def test_mask_preserves_codes_with_no_hidden_characters
    ['', 'A', 'AB', 'ABC', 'ABCD'].each do |code|
      original = code.dup
      assert_equal original, Tracking.mask(code), "code: #{original.inspect}"
      assert_equal original, code
    end
  end
end
