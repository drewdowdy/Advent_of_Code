=begin

https://adventofcode.com/2025/day/4

PDBAD

=== PROBLEM ===

Given a grid of '@' and '.' determine how many '@' have 4 or fewer '@' symbols surrounding them

Rules:
- surrounding spaces are the following '.' symbols:
...
.@.
...

=== DATA ===

Input: lines of various '@' and '.'
Intermediate:
- array of strings
Output: the number of '@' symbols with 4 or fewer '@' symbols surrounding them

=== BRAINSTORM ===

create a array of strings where grid[x][y] can give the symbol at (x,y)

check surrounding spots (x,y)

(x - 1, y - 1) (x - 1, y) (x - 1, y + 1)
(x,y - 1)           .     (x,y + 1)
(x + 1, y - 1) (x + 1, y) (x + 1, y + 1)

(10,10)

(9,9)  (9,10)  (9,11)
(10,9)   .     (10,11)
(11,9) (11,10) (11,11)

iterate over the range of the size of the array (x)
  iterate over the range of the size of the string (y)
    skip if current is '.'
    count surrounding spaces with '@'

=end

# Helper Methods
def load_file_content(rel_path)
  full_path = File.join(__dir__, rel_path)
  content = File.read(full_path)
end

def parse(content)
  content.split("\n")
end

content = load_file_content('input.txt')
grid = parse(content)

def inside_grid?(grid, x, y)
  x >= 0 && x < grid.size && y >= 0 && y < grid.size
end

def get_neighbors(grid, x, y)
  neighbors = []
  
  [-1, 0, 1].each do |dx|
    [-1, 0, 1].each do |dy|
      next if dx == 0 && dy == 0 # skip the cell itself
      
      x_pos = x + dx
      y_pos = y + dy

      neighbors << grid[x_pos][y_pos] if inside_grid?(grid, x_pos, y_pos)
    end
  end

  neighbors
end

def solution_1(grid)
  result = 0

  (0..grid.size - 1).each do |x|
    (0..grid[0].size - 1).each do |y|
      next if grid[x][y] == '.'

      surrounding = get_neighbors(grid, x, y)
      result += 1 if surrounding.count('@') < 4
    end
  end

  result
end

puts "Part 1: #{solution_1(grid)}"
# ✅ 1489

def update_grid(grid)
  removed_total = 0

  (0..grid.size - 1).each do |x|
    (0..grid[0].size - 1).each do |y|
      next if grid[x][y] != '@'

      surrounding = get_neighbors(grid, x, y)

      if surrounding.count('@') < 4
        removed_total += 1 
        grid[x][y] = 'x'
      end
    end
  end

  removed_total
end

def solution_2(grid)
  until update_grid(grid) == 0
    update_grid(grid)
  end

  removed = 0

  grid.each do |line|
    removed += line.count('x')
  end

  removed
end

test_grid = [
  '..@@.@@@@.',
  '@@@.@.@.@@',
  '@@@@@.@.@@',
  '@.@@@@..@.',
  '@@.@@@@.@@',
  '.@@@@@@@.@',
  '.@.@.@.@@@',
  '@.@@@.@@@@',
  '.@@@@@@@@.',
  '@.@.@@@.@.'
]

# puts '', 'Original:', test_grid, ''
puts "Part 2: #{solution_2(grid)}"
# 3236 ❌ too low
# 8890 ✅