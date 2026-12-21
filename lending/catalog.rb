module Catalog
  module_function

  # Remove a leading English article (a, an, the), ignoring case,
  # only when followed by a space. Titles have single spaces between words.
  def sort_title(title)
    title.sub(/\A(the|a|an) /i, '')
  end

  # A shelf reference consists of one to three uppercase ASCII letters
  # followed immediately by exactly three ASCII digits.
  def shelf?(code)
    /\A[A-Z]{1,3}[0-9]{3}\z/.match?(code)
  end

  # Titles matching ALL query words, case-insensitive whole words.
  # Titles are space-separated ASCII words; preserve order and duplicates.
  # An empty query matches everything.
  def search(titles, words)
    titles.select { |t| words.all? { |w| t.downcase.split(' ').include?(w.downcase) } }
  end

  # Extract the year from the last four characters of an accession
  # number. Input is a string of eight decimal digits.
  def year(accession)
    accession[-4, 4].to_i
  end

  # Given "surname, given names", return "given names surname".
  # Names may contain spaces but no commas.
  def display(author)
    author.split(', ').reverse.join(' ')
  end

  # True iff the supplied 13 digits have a valid ISBN-13 checksum.
  # Starting at the left, weights alternate 1 and 3 including the check
  # digit. The weighted sum must be a multiple of ten.
  def checksum?(isbn)
    isbn.chars.each_with_index.sum { |d, i| d.to_i * (i.even? ? 1 : 3) } % 10 == 0
  end
end
