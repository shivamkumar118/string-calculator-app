class StringCalculator
  class NegativeNumberError < StandardError; end

  def self.add(numbers)
    return 0 if numbers.empty?

    # Handle custom delimiter
    if numbers.start_with?('//')
      delimiter, numbers = parse_custom_delimiter(numbers)
    else
      delimiter = /[,\n]/
    end

    # Split by delimiter and convert to integers
    number_array = numbers.split(delimiter).map(&:strip).reject(&:empty?).map(&:to_i)

    # Check for negative numbers
    negative_numbers = number_array.select(&:negative?)
    if negative_numbers.any?
      raise NegativeNumberError, "negative numbers not allowed #{negative_numbers.join(', ')}"
    end

    number_array.sum
  end

  private

  def self.parse_custom_delimiter(numbers)
    lines = numbers.split("\n", 2)
    delimiter = lines[0][2..-1] # Remove "//" prefix
    [delimiter, lines[1]]
  end
end