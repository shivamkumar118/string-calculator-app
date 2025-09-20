require 'rails_helper'

RSpec.describe StringCalculator do
  describe '.add' do
    context 'when given an empty string' do
      it 'returns 0' do
        expect(StringCalculator.add('')).to eq(0)
      end
    end

    context 'when given a single number' do
      it 'returns the number' do
        expect(StringCalculator.add('1')).to eq(1)
        expect(StringCalculator.add('5')).to eq(5)
      end
    end

    context 'when given comma-separated numbers' do
      it 'returns the sum' do
        expect(StringCalculator.add('1,2')).to eq(3)
        expect(StringCalculator.add('1,2,3')).to eq(6)
        expect(StringCalculator.add('10,20,30')).to eq(60)
      end
    end

    context 'when given newline-separated numbers' do
      it 'returns the sum' do
        expect(StringCalculator.add("1\n2")).to eq(3)
        expect(StringCalculator.add("1\n2\n3")).to eq(6)
      end
    end

    context 'when given mixed delimiters' do
      it 'returns the sum' do
        expect(StringCalculator.add("1\n2,3")).to eq(6)
        expect(StringCalculator.add("1,2\n3,4")).to eq(10)
      end
    end

    context 'when given custom delimiters' do
      it 'returns the sum' do
        expect(StringCalculator.add("//;\n1;2")).to eq(3)
        expect(StringCalculator.add("//|\n1|2|3")).to eq(6)
        expect(StringCalculator.add("//***\n1***2***3")).to eq(6)
      end
    end

    context 'when given negative numbers' do
      it 'raises NegativeNumberError' do
        expect { StringCalculator.add('-1') }.to raise_error(StringCalculator::NegativeNumberError, 'negative numbers not allowed -1')
        expect { StringCalculator.add('1,-2,3') }.to raise_error(StringCalculator::NegativeNumberError, 'negative numbers not allowed -2')
        expect { StringCalculator.add('1,-2,-3') }.to raise_error(StringCalculator::NegativeNumberError, 'negative numbers not allowed -2, -3')
      end
    end

    context 'when given invalid input' do
      it 'raises ArgumentError' do
        expect { StringCalculator.add('1,abc') }.to raise_error(ArgumentError, 'Invalid input format')
        expect { StringCalculator.add('1,2.5') }.to raise_error(ArgumentError, 'Invalid input format')
        expect { StringCalculator.add('1,') }.to raise_error(ArgumentError, 'Invalid input format')
      end
    end

    context 'when given JSON-escaped newlines' do
      it 'handles escaped newlines correctly' do
        expect(StringCalculator.add("1\\n2")).to eq(3)
        expect(StringCalculator.add("1\\n2,3")).to eq(6)
      end
    end
  end
end
