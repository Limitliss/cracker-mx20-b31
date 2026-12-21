require 'minitest/autorun'
require_relative '../../lending/loans'

class LoansExtendDueTest < Minitest::Test
  def test_overdue_renewal_starts_after_today
    assert_equal 17, Loans.extend_due(10, 4, 7)
  end

  def test_early_renewal_starts_after_previous_due_date
    assert_equal 17, Loans.extend_due(4, 10, 7)
  end

  def test_renewal_on_due_date
    assert_equal 11, Loans.extend_due(10, 10, 1)
  end
end
