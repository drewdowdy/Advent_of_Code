=begin

https://adventofcode.com/2025/day/1

PDBAD

=== PROBLEM ===

Given some list of ID ranges, return the sum of IDs that are invalid. Invalid IDs are ones that are ones composed of digits repeated twice.

Rules:
- must check every number within the range

=== DATA ===

input: string of ranges seperated by a single comma
intermediate:
  - array of ranges
  - integer of ID
  - integer of sum
output: the sum of all incorrect IDs

=== BRAINSTORM ===

iterate over the list of ranges
extract the start/end of ranges
for every num in the range
  check for repeating digits (use regex?)
  add to sum if repeating
return the sum

regex: /^(\d+)\1$/

^   start anchor
()  capture group
\d+ one or more of any digit
\1  previous group
$   end anchor

>> matches with 1 or more digits where the start and end groups are the same

* repeading nums will ALWAYS have an even number of digits (ignore odd num of digits)
* need to compare first_half with second_half

- split the number in half with #digits.reverse, then rejoin and change to integers
- if the first half is the same as the second, its invalid

=== ALGORITHM ===

initialize 'sum' to 0
iterate over ranges (num)
  if num is a double num, add to sum
return the sum

=end

require 'pry'

# Helper Methods
def load_file_content(rel_path)
  full_path = File.join(__dir__, rel_path)
  content = File.read(full_path)
end

def parse(content)
  content.split(',')
end

def invalid?(number)
  /^(\d+)\1$/ =~ (number.to_s)
end

# Solution Method
def solution_1(ranges)
  sum = 0

  ranges.each do |range|
    start_id, end_id = range.split('-').map(&:to_i)

    (start_id..end_id).each do |id|
      next if id.digits.size.odd?
      sum += id if invalid?(id)
    end
  end

  sum
end

content = load_file_content('input.txt')
ranges = parse(content)

# puts "Part 1: #{solution_1(ranges)}"

# ✅ 35367539282

# === Part 2 ===

def invalid?(number)
  # repeating nums can be anywhere in the id
  /^(\d+)\1+$/.match?(number.to_s)

  # digits = number.digits.reverse
# 
  # digits.each do |digit|
    # (1..digits.size).each do |times|
      # return false if digit * times == number
    # end
  # end
# 
  # true
end

def solution_2(ranges)
  sum = 0

  ranges.each do |range|
    start_id, end_id = range.split('-').map(&:to_i)

    (start_id..end_id).each do |id|
      sum += id if invalid?(id)
    end
  end

  sum
end

puts "Part 2: #{solution_2(ranges)}"

# ❌ 3316652369621150 too high
# ❌ 1402800010789461 too high
# ❌ 45803615932      too low
# ❌ 45814076230

# Test #invalid?
invalid_ids = [
  12341234,
  123123123,
  1212121212,
  1111111,
  11,
  22,
  99,
  111,
  999,
  1010,
  1188511885,
  222222,
  446446,
  38593859,
  565656,
  824824,
  2121212121
]

# invalid_ids.each do |id|
#   puts !!invalid?(id)
# end