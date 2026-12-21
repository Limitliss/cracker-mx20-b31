module Loans
  module_function

  # Last permitted return day, given a positive term in calendar days.
  # The checkout day counts as day one.
  def due(checkout, term)
    checkout + term - 1
  end

  # Fines: first two overdue days free, then 15 cents per day, maximum
  # 500 cents per loan. Return day can precede the due day.
  def fine(due, returned)
    [[returned - due - 2, 0].max * 15, 500].min
  end

  # Renew for a positive term starting after the later of today and
  # the previous due date. Return the new due date.
  def extend_due(today, due, term)
    [today, due].max + term
  end

  # Service desk open on weekdays 0..4, closed 5..6. Day zero is Monday.
  # Return the first open day on or after day.
  def desk_day(day)
    day % 7 >= 5 ? day + 1 : day
  end

  # A positive reminder interval repeats every interval days after checkout.
  # True if today is a reminder day. Do not remind on or before checkout.
  def remind?(checkout, today, interval)
    today >= checkout && (today - checkout) % interval == 0
  end

  # Count overdue loans as of today. Loans due today aren't overdue.
  def overdue_count(dues, today)
    dues.count { |due| due < today }
  end
end
