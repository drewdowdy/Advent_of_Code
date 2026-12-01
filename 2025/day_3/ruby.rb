=begin

https://adventofcode.com/2025/day/3

=== BRAINSTORM ===

* can't find the highest number first
* check behind and ahead?

=end

require 'pry'
require_relative '../../progress_bar.rb'

# Helper Methods
def load_file_content(rel_path)
  full_path = File.join(__dir__, rel_path)
  content = File.read(full_path)
end

def parse(content)
  content.split("\n").map(&:to_i).map do |line|
    line.digits.reverse
  end
end

content = load_file_content('input.txt')
banks = parse(content)

test_banks = [
  [9, 8, 7, 6, 5, 4, 3, 2, 1, 1, 1, 1, 1, 1, 1],
  [8, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 9],
  [2, 3, 4, 2, 3, 4, 2, 3, 4, 2, 3, 4, 2, 7, 8],
  [8, 1, 8, 1, 8, 1, 9, 1, 1, 1, 1, 2, 1, 1, 1]
]

def solution_1(banks)
  sum = 0
  progress_bar = ProgressBar.new(banks.size)

  banks.each do |bank|
    max = bank.max
    idx = bank.index(max)
    left_remaining = idx > 0 ? bank[0..(idx - 1)] : []
    right_remaining = idx < (bank.size - 1) ? bank[(idx + 1)..-1] : []

    choice_1 = "#{max}#{right_remaining.max}".to_i
    choice_2 = "#{left_remaining.max}#{max}".to_i

    highest = [choice_1, choice_2].max

    sum += highest
  end

  sum
end

# puts "Test: #{solution_1(test_banks)}"
# 98
# 89
# 78
# 92

puts "Part 1: #{solution_1(banks)}"
# ❌ 17429 : too high
# ✅ 17427


def solution_2(banks)
  progress_bar = ProgressBar.new(banks.size)
  sum = 0
  
  banks.each do |bank|
    remaining = bank.dup
    result = []

    until result.size == 12

    end

    sum += result.join.to_i
    progress_bar.increment
  end
  
  sum
end

def solution_2_brute_force(banks)
  progress_bar = ProgressBar.new(banks.size ** 12)
  sum = 0

  banks.each do |bank|
    combos = bank.combination(12)
    highest = combos.max_by do |combo|
      progress_bar.increment
      sleep 0.000001
      # binding.pry
      combo.join.to_i
    end

    sum += highest.join.to_i
  end

  sum
end

# puts "Test: #{solution_2(test_banks)}"
# 987654321111
# 811111111119
# 434234234278
# 888911112111 +
# _____________
# 3121910778619

# puts "Part 2: #{solution_2(banks)}"
puts "Brute force: #{solution_2_brute_force(banks)}"
