require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogSortTitleTest < Minitest::Test
  def test_removes_leading_articles_regardless_of_case_without_mutating_title
    %w[a A an AN An the THE The tHe].each do |article|
      title = "#{article} Hobbit".freeze
      assert_equal 'Hobbit', Catalog.sort_title(title), title
      assert_equal "#{article} Hobbit", title
    end
  end

  def test_only_removes_an_article_at_the_start_followed_by_a_space
    ['Theatre', 'Another Book', 'A', 'an', 'THE', 'Read the Book', ''].each do |title|
      assert_equal title, Catalog.sort_title(title.freeze)
    end
    assert_equal 'The Hobbit', Catalog.sort_title('The The Hobbit')
  end
end
