require 'minitest/autorun'
require_relative '../../lending/fees'

class FeesDuplexTest < Minitest::Test
  def test_each_document_starts_on_a_fresh_sheet
    pages = [1, 3, 2].freeze
    assert_equal 4, Fees.duplex(pages)
    assert_equal [1, 3, 2], pages
    assert_equal 2, Fees.duplex([1, 1])
  end

  def test_empty_zero_and_even_page_counts
    assert_equal 0, Fees.duplex([])
    assert_equal 0, Fees.duplex([0, 0])
    assert_equal 3, Fees.duplex([2, 4, 0])
    assert_equal 2, Fees.duplex([3])
  end
end
