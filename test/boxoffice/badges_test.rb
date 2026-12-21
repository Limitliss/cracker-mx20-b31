require 'minitest/autorun'
require_relative '../../boxoffice/badges'

class BadgesTest < Minitest::Test
  def test_normalize_removes_spaces_and_tabs_without_mutating_input
    venue = " grand\t-west hall\t "
    original = venue.dup
    assert_equal 'GRAND-WESTHALL', Badges.normalize(venue)
    assert_equal original, venue
  end

  def test_parse_preserves_hyphenated_venue_and_serial_leading_zeroes
    assert_equal ['GRAND-WEST-HALL', '000042'], Badges.parse('GRAND-WEST-HALL-000042')
    assert_equal ['HALL', '000000'], Badges.parse('HALL-000000')
  end

  def test_valid_serial_requires_exactly_six_ascii_digits_in_the_whole_string
    %w[000000 123456 999999].each do |text|
      assert Badges.valid_serial?(text), text.inspect
    end
    ["123456\n", "\n123456", "prefix\n123456\nsuffix", '', '12345',
     '1234567', '１２３４５６', '12345a'].each do |text|
      refute Badges.valid_serial?(text), text.inspect
    end
  end

  def test_check_digit_returns_zero_when_weighted_sum_is_a_multiple_of_ten
    { '0' => 0, '000000' => 0, '13' => 0, '123456' => 5 }.each do |digits, expected|
      assert_equal expected, Badges.check_digit(digits), "check digit for #{digits}"
    end
  end

  def test_serial_is_six_digits_with_leading_zeroes
    { 0 => '000000', 1 => '000001', 42 => '000042',
      12345 => '012345', 999999 => '999999' }.each do |number, expected|
      assert_equal expected, Badges.serial(number), "serial #{number}"
    end
  end
end
