require 'minitest/autorun'
require_relative '../../boxoffice/seating'

class SeatingTest < Minitest::Test
  def test_crossings_counts_aisles_after_the_left_seat_not_after_the_right
    aisles = [2, 2, 4].freeze
    assert_equal 1, Seating.crossings(2, 3, aisles)
    assert_equal 1, Seating.crossings(3, 2, aisles)
    assert_equal 0, Seating.crossings(1, 2, aisles)
    assert_equal 0, Seating.crossings(2, 1, aisles)
    assert_equal 0, Seating.crossings(2, 2, aisles)
    assert_equal 2, Seating.crossings(1, 5, aisles)
    assert_equal 0, Seating.crossings(1, 5, [])
    assert_equal [2, 2, 4], aisles
  end

  def test_central_uses_the_centre_of_one_based_seats
    available = [4, 2, 3].freeze
    assert_equal 3, Seating.central(5, available)
    assert_equal 3, Seating.central(6, [4, 3])
    assert_equal 4, Seating.central(6, [5, 4])
    assert_equal 1, Seating.central(1, [1])
    assert_nil Seating.central(5, [])
    assert_equal [4, 2, 3], available
  end

  def test_row_sign_handles_alphabet_boundaries
    { 1 => 'A', 25 => 'Y', 26 => 'Z', 27 => 'AA',
      52 => 'AZ', 53 => 'BA', 702 => 'ZZ', 703 => 'AAA' }.each do |index, sign|
      assert_equal sign, Seating.row_sign(index), "row #{index}"
    end
  end

  def test_mirror_preserves_one_based_seat_numbers
    assert_equal 10, Seating.mirror(10, 1)
    assert_equal 1, Seating.mirror(10, 10)
    assert_equal 6, Seating.mirror(10, 5)
    assert_equal 3, Seating.mirror(5, 3)
    assert_equal 1, Seating.mirror(1, 1)
  end

  def test_first_block_returns_one_based_start_of_first_fitting_block
    row = '#..#...'.freeze
    assert_equal 2, Seating.first_block(row, 2)
    assert_equal 5, Seating.first_block(row, 3)
    assert_equal 1, Seating.first_block('...', 3)
    assert_equal 3, Seating.first_block('##.', 1)
    assert_nil Seating.first_block(row, 4)
    assert_nil Seating.first_block('###', 1)
    assert_nil Seating.first_block('', 1)
    assert_equal '#..#...', row
  end
end
