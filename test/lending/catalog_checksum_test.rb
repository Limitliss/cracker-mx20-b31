require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogChecksumTest < Minitest::Test
  def test_valid_isbn_uses_weight_one_for_leftmost_digit
    assert Catalog.checksum?('9780306406157'.freeze)
    assert Catalog.checksum?('9780140328721')
  end

  def test_rejects_incorrect_check_digit
    refute Catalog.checksum?('9780306406158')
    refute Catalog.checksum?('9780306406159')
  end
end
