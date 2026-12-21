require 'minitest/autorun'
%w[catalog circulation fees loans].each { |name| require_relative "../../lending/#{name}" }

class LendingSmokeTest < Minitest::Test
  def test_branch
    assert_equal 30, Fees.printing(3)
    assert_equal 1, Loans.overdue_count([2, 3], 3)
    assert_equal 4, Circulation.slots(5, 1)
    assert_equal 'Hobbit', Catalog.sort_title('the Hobbit')
  end
end
