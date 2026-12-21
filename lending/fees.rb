module Fees
  module_function

  # Printing: 10 cents per sheet for first 20 sheets, 6 per additional sheet.
  def printing(sheets)
    [sheets, 20].min * 10 + [sheets - 20, 0].max * 6
  end

  # Duplex printing: each document starts on a fresh sheet. Return total
  # sheets required for the given list of page counts.
  def duplex(pages)
    pages.sum { |count| (count + 1) / 2 }
  end

  # Late fee waiver: waive the smallest positive charge once.
  # Return the total still payable, zero for no charges.
  def waiver(charges)
    charges.sum - (charges.select(&:positive?).min || 0)
  end

  # Refund a prepaid membership pro rata for unused months. Round to the
  # nearest cent, exact halves up. Term is positive, unused in 0..term.
  def refund(total, unused, term)
    (2 * total * unused + term) / (2 * term)
  end

  # Photocopy credit packs: 25 credits per pack, 200 cents per pack.
  # Return the minimum cost of covering the shortfall after existing credit.
  def top_up(needed, credit)
    return 0 if credit >= needed

    ((needed - credit + 24) / 25) * 200
  end

  # Return how many complete dollars remain after paying the fee.
  # Balance is at least the fee.
  def dollars(balance, fee)
    (balance - fee) / 100
  end
end
