require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogSearchTest < Minitest::Test
  def test_matches_all_query_words_as_whole_words_ignoring_case
    titles = ['Cart Art', 'Art History', 'Earth History', 'HISTORY art', 'Art History', 'Art'].map(&:freeze).freeze
    words = ['ART', 'history'].map(&:freeze).freeze

    assert_equal ['Art History', 'HISTORY art', 'Art History'], Catalog.search(titles, words)
    assert_equal ['Art History', 'HISTORY art', 'Art History'], Catalog.search(titles, ['art', 'art', 'history'])
  end

  def test_empty_query_preserves_every_title_and_duplicates
    titles = ['Art', 'Cart', 'Art'].map(&:freeze).freeze
    assert_equal titles, Catalog.search(titles, [].freeze)
    assert_equal [], Catalog.search([].freeze, ['art'].freeze)
  end
end
