class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?
    
    # Split by comma or newline and convert to integers
    number_array = numbers.split(/[,\n]/).map(&:strip).reject(&:empty?).map(&:to_i)
    number_array.sum
  end
end