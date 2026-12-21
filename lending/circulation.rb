module Circulation
  module_function

  # Each borrower may have up to limit simultaneous loans. Return remaining
  # slots even for a borrower already over the limit (then return zero).
  def slots(limit, checked_out)
    [limit - checked_out, 0].max
  end

  # Return a list of all requested book IDs missing from stock.
  # Each stock entry can satisfy just one request. Preserve request order.
  def missing(requests, stock)
    remaining = stock.tally
    requests.reject do |id|
      if remaining.fetch(id, 0) > 0
        remaining[id] -= 1
        true
      else
        false
      end
    end
  end

  # Returns [book ID, number of loans] for the most borrowed book.
  # Break ties by smallest numeric book ID. Return nil for an empty log.
  def favourite(log)
    log.tally.max_by { |id, count| [count, -id] }
  end

  # List borrowers with two or more loans, once each in ascending ID order.
  def repeat_borrowers(log)
    log.tally.select { |_, n| n >= 2 }.keys.sort
  end

  # Return a new list with the last occurrence of book removed (undo
  # latest scan). Do nothing to the contents if absent.
  def undo(log, book)
    copy = log.dup
    i = copy.rindex(book)
    copy.delete_at(i) if i
    copy
  end

  # Return the number of distinct ordered adjacent pairs of IDs in a log.
  def pair_count(log)
    log.each_cons(2).to_a.uniq.length
  end
end
