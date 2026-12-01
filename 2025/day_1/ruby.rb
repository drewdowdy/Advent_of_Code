=begin

https://adventofcode.com/2025/day/1

=end

# Helper Methods
def load_file_content(rel_path)
  full_path = File.join(__dir__, rel_path)
  content = File.read(full_path)
end

def parse(content)
  content.split("\n")
end

# Solution Method
def solution_1(input)
  moves = input
  dial = 50
  password = 0

  moves.each do |move|
    direction = move[0]
    number = move[1, (move.length - 1)].to_i

    if direction == 'L'
      dial = (dial - number) % 100
    elsif direction == 'R'
      dial = (dial + number) % 100
    end

    password += 1 if dial.zero?
  end

  password
end

content = load_file_content('input.txt')
moves = parse(content)

puts "Part 1: #{solution_1(moves)}"
# ✅ 1123

# === Part 2 ===

# we must count the number of times the dial PASSES zero, not stops at zero

def solution_2(moves)
  dial = 50
  password = 0

  moves.each do |move|
    direction = move[0]
    number = move[1, (move.length - 1)].to_i

    if direction == 'L'
      q, r = (dial - number).divmod(100)
    else # 'R'
      q, r = (dial + number).divmod(100)
    end

    zero_passes = if r == 0
                    q.abs > 0 ? q.abs - 1 : 0
                  else
                    q.abs
                  end

    password += zero_passes
    dial = r
  end

  password
end

puts "Part 2: #{solution_2(moves)}"

# ❌ 225187 is too high
# ❌ 6706   is too high
# ❌ 7829   is too high
# ❌ 6041   is incorrect
# ❌ 479    is incorrect
# ❌ 6721   is incorrect
