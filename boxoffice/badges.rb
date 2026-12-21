module Badges
  module_function

  # Render a serial in 0..999999 as six decimal digits.
  def serial(number)
    number.to_s.rjust(6, '0')
  end

  # Parse a valid code "VENUE-NNNNNN" into [venue, serial_string].
  # Venue is one or more uppercase words joined by hyphens.
  def parse(code)
    venue, _, serial = code.rpartition('-')
    [venue, serial]
  end

  # Return true only for exactly six ASCII digits. Input may be any UTF-8 string.
  def valid_serial?(text)
    /\A[0-9]{6}\z/.match?(text)
  end

  # Check digit: multiply digits from left to right by 1, 3, 1, 3, ...
  # Return the single digit to add to the sum to reach a multiple of ten.
  def check_digit(digits)
    sum = digits.chars.each_with_index.sum { |c, i| c.to_i * (i.even? ? 1 : 3) }
    (10 - sum % 10) % 10
  end

  # Uppercase the ASCII venue code and remove spaces and tabs, preserving hyphens.
  def normalize(venue)
    venue.upcase.delete(" \t")
  end

  # Return the initials of whitespace-separated ASCII words, in uppercase.
  def initials(name)
    name.split.map { |word| word[0].upcase }.join
  end
end
