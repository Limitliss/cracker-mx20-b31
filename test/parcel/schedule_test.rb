require 'minitest/autorun'
require_relative '../../parcel/schedule'

class ParcelScheduleTest < Minitest::Test
  def test_next_business_day_skips_weekends
    [1, 2, 3, 4, 0, 0, 0].each_with_index do |expected, day|
      assert_equal expected, Schedule.next_business_day(day), "day #{day}"
    end
  end

  def test_local_minute_wraps_signed_offsets_into_the_day
    assert_equal 1380, Schedule.local_minute(0, -60)
    assert_equal 1439, Schedule.local_minute(59, -60)
    assert_equal 0, Schedule.local_minute(60, -60)
    assert_equal 0, Schedule.local_minute(0, -1440)
    assert_equal 60, Schedule.local_minute(1380, 120)
  end

  def test_days_in_transit_counts_full_elapsed_days_not_calendar_boundaries
    assert_equal 0, Schedule.days_in_transit(1439, 1440)
    assert_equal 0, Schedule.days_in_transit(100, 1539)
    assert_equal 1, Schedule.days_in_transit(100, 1540)
    assert_equal 1, Schedule.days_in_transit(100, 2979)
    assert_equal 2, Schedule.days_in_transit(100, 2980)
    assert_equal 0, Schedule.days_in_transit(100, 100)
  end

  def test_collection_includes_now_when_already_on_an_interval
    assert_equal 0, Schedule.collection(0, 15)
    assert_equal 60, Schedule.collection(60, 15)
    assert_equal 60, Schedule.collection(59, 15)
    assert_equal 75, Schedule.collection(61, 15)
    assert_equal 7, Schedule.collection(7, 1)
  end

  def test_pickup_slot_includes_start_but_excludes_finish
    refute Schedule.available?(9, 10, 20)
    assert Schedule.available?(10, 10, 20)
    assert Schedule.available?(15, 10, 20)
    refute Schedule.available?(20, 10, 20)
    refute Schedule.available?(21, 10, 20)
  end

  def test_zero_length_pickup_slot_is_never_available
    refute Schedule.available?(10, 10, 10)
  end
end
