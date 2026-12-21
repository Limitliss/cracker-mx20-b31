module Seating
  module_function

  # Return the first 1-based seat starting a block of count free seats in
  # this row ('.' free, '#' taken). Count is positive. Return nil if absent.
  def first_block(row, count)
    row.index('.' * count)&.succ
  end

  # In a row of width seats numbered 1..width, return the seat opposite
  # this one when viewed from backstage. Width and seat are positive.
  def mirror(width, seat)
    width + 1 - seat
  end

  # Return distinct 1-based seats still selectable, in ascending order.
  def remaining(width, sold)
    (1..width).to_a - sold
  end

  # Convert a positive row index to its sign: A..Z, AA..AZ, BA..BZ, ...
  def row_sign(index)
    sign = +''
    while index > 0
      index, digit = (index - 1).divmod(26)
      sign.prepend((65 + digit).chr)
    end
    sign
  end

  # Choose the listed seat nearest the centre, lower number on ties.
  # Available seats are 1-based and within width. Return nil for no seats.
  def central(width, available)
    available.min_by { |seat| [(2 * seat - (width + 1)).abs, seat] }
  end

  # Aisles are marked by the number of the last seat to their left.
  # Count aisles crossed travelling between two 1-based seats in either direction.
  def crossings(from, to, aisles)
    left, right = [from, to].minmax
    aisles.uniq.count { |mark| left <= mark && mark < right }
  end
end
