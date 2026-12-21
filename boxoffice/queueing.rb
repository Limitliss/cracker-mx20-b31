module Queueing
  module_function

  # First distinct applicants to fit into limit seats, one seat each.
  def admit(applicants, limit)
    applicants.uniq.first(limit)
  end

  # Each party is [name, size] with positive size. Admit the longest prefix
  # that fits, never splitting parties or skipping ahead. Return their names.
  def parties(queue, capacity)
    queue.each_with_object([]) do |(name, size), admitted|
      break admitted if size > capacity

      admitted << name
      capacity -= size
    end
  end

  # Remove just the earliest request from this applicant. Return the new queue.
  def cancel(queue, applicant)
    result = queue.dup
    index = result.index(applicant)
    result.delete_at(index) if index
    result
  end

  # Positive rotation: move that many entries from the front to the back,
  # wrapping as needed. Negative rotation is the reverse.
  def rotate(queue, steps)
    queue.rotate(steps)
  end

  # Interleave the two lines, starting with a. Keep all leftovers, in order.
  # Both lines contain nonempty names.
  def alternate(a, b)
    Array.new([a.length, b.length].max) { |i| [a[i], b[i]] }.flatten.compact
  end

  # Position of the first occurrence, counting from one. Missing means nil.
  def position(queue, applicant)
    queue.index(applicant)&.succ
  end
end
