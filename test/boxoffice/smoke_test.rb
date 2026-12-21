require 'minitest/autorun'
%w[badges queueing seating tickets].each { |name| require_relative "../../boxoffice/#{name}" }

class BoxOfficeSmokeTest < Minitest::Test
  def test_matinee
    assert_equal 'B', Seating.row_sign(2)
    assert_equal 1200, Tickets.admission(12, 2400)
    assert_equal ['Jo'], Queueing.admit(['Jo', 'Lou'], 1)
    assert_equal ['HALL', '123456'], Badges.parse('HALL-123456')
  end
end
