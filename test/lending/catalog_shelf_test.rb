require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogShelfTest < Minitest::Test
  def test_requires_exactly_three_digits
    %w[A1 AB12 ABC1234].each { |code| refute Catalog.shelf?(code), code }
    %w[A000 AB012 ABC123].each { |code| assert Catalog.shelf?(code.freeze), code }
  end

  def test_requires_one_to_three_uppercase_ascii_letters_and_no_extra_text
    ['', '123', 'ABCD123', 'a123', 'A12x', ' A123', "A123\n"].each do |code|
      refute Catalog.shelf?(code), code.inspect
    end
  end
end
