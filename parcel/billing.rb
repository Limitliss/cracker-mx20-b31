module Billing
  module_function

  # Standard shipping is 595 cents, waived on subtotals of $50 or more.
  def shipping(subtotal)
    subtotal >= 5000 ? 0 : 595
  end

  # Return tax in cents, nearest cent, half up. Rate is in basis points.
  def tax(cents, rate)
    (cents * rate + 5000) / 10_000
  end

  # Percent coupon, rounded down and never exceeding the cap. Percent in 0..100.
  def coupon(cents, percent, cap)
    [cents * percent / 100, cap].min
  end

  # Refund delivery plus merchandise minus fee; never debit the customer.
  def refund(goods, delivery, fee)
    [goods + delivery - fee, 0].max
  end

  # Total handling fee: first 3 boxes at 120 each, then 90 per extra box.
  def handling(boxes)
    boxes <= 3 ? boxes * 120 : 3 * 120 + (boxes - 3) * 90
  end

  # Split cents equally across n > 0 payees. First payees get the extra cents.
  def split(cents, n)
    share, extra = cents.divmod(n)
    Array.new(n) { |i| share + (i < extra ? 1 : 0) }
  end
end
