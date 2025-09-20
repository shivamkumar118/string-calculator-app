class StringCalculator
  def self.add(numbers)
    return 0 if numbers.empty?
    
    # Split by comma and convert to integers
    number_array = numbers.split(',').map(&:strip).reject(&:empty?).map(&:to_i)
    number_array.sum
  end
end