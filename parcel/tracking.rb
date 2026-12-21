module Tracking
  module_function

  # Latest scan status by timestamp. For equal times prefer the last input.
  # Scans are [timestamp, status]. No scans means nil.
  def latest(scans)
    scans.reverse_each.max_by(&:first)&.last
  end

  # Collapse consecutive equal statuses, retaining later returns to a status.
  def history(statuses)
    statuses.chunk_while { |previous, current| previous == current }.map(&:first)
  end

  # One-based page of results, or [] past the end. Page and size are positive.
  def page(results, number, size)
    results.slice((number - 1) * size, size) || []
  end

  # For each requested id, return its carrier or nil in request order.
  def carriers(ids, lookup)
    ids.map { |id| lookup[id] }
  end

  # Return unique tracking codes in first-seen order, ignoring nil scans.
  def codes(scans)
    scans.compact.uniq
  end

  # Keep only final four characters visible, with one star per hidden character.
  def mask(code)
    '*' * [code.length - 4, 0].max + code[[code.length - 4, 0].max, 4]
  end
end
