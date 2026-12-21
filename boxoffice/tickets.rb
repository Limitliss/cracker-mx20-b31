module Tickets
  module_function

  # Buy two get one free, repeated as often as possible for equal-price seats.
  def bundle(quantity, price)
    (quantity - quantity / 3) * price
  end

  # Online booking fee is 4% rounded UP to the cent, capped at 350 per order.
  def booking_fee(total)
    [(total * 4 + 99) / 100, 350].min
  end

  # Free admission through age 5, half price (round price down) for ages
  # 6..17 and 65+, full price otherwise.
  def admission(age, price)
    return 0 if age < 6
    return price / 2 if age < 18 || age >= 65

    price
  end

  # Spend store credit on tickets only. Delivery must be paid in cash.
  # Return the total cash due.
  def cash_due(tickets, delivery, credit)
    [tickets - credit, 0].max + delivery
  end

  # The cheaper of two passes is free. Return the amount still due.
  def pair(a, b)
    [a, b].max
  end

  # Inclusive VAT: return the tax portion of a gross amount, rounding down.
  # A rate of 20 means gross = net * 1.20.
  def included_tax(gross, rate)
    gross * rate / (100 + rate)
  end
end
