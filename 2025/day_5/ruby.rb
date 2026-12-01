=begin

https://adventofcode.com/2025/day/5

=end

require_relative '../../progress_bar.rb'

# Helper Methods
def load_file_content(rel_path)
  full_path = File.join(__dir__, rel_path)
  content = File.read(full_path)
end

def parse(content)
  ranges_str, ids_str = content.split("\n\n")
  
  ranges = ranges_str.split("\n").map do |str|
    range_start, range_end = str.split('-')
    range_start.to_i..range_end.to_i
  end

  ids = ids_str.split("\n").map(&:to_i)

  [ranges, ids]
end

content = load_file_content('input.txt')
ranges, ids = parse(content)

# Solution
def solution_1(ranges, ids)
  fresh_num = 0

  ids.each do |id|
    in_range = ranges.any? do |range|
      range.include?(id)
    end

    fresh_num += 1 if in_range
  end

  fresh_num
end

puts "Part 1: #{solution_1(ranges, ids)}"
# 611 ✅

=begin

=== BRAINSTORM ===

sort all ranges by first numbers
merge all ranges with same start numbers

=end
# count the number of items between possibly overlapping ranges

def solution_2(ranges)
  sorted = ranges.sort_by do |range|
    range.begin
  end

  merged = []
  current = sorted[0]

  sorted[1..].each do |range|
    if range.begin <= current.end + 1 # overlapping
      current = current.begin..[current.end, range.end].max
    else
      merged << current
      current = range
    end
  end
  merged << current

  total = 0

  merged.each do |range|
    total += range.size
  end

  total
end

puts "Part 2: #{solution_2(ranges)}"
# 345995423801866 ✅
