require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogYearTest < Minitest::Test
  def test_reads_year_from_last_four_digits
    assert_equal 2026, Catalog.year('12342026'.freeze)
    assert_equal 1999, Catalog.year('00001999'.freeze)
  end

  def test_converts_leading_zero_year_to_integer
    assert_equal 42, Catalog.year('98760042'.freeze)
    assert_equal 0, Catalog.year('12340000'.freeze)
  end
end
