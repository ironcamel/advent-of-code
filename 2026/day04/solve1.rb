def main
  patterns = File.read('input-large.txt').split()
  colors = %w[r o y g b v]
  candidates = []
  candidates[1] = colors.product()
  candidates[2] = colors.product(colors)
  candidates[3] = colors.product(colors, colors)
  candidates[4] = colors.product(colors, colors, colors)
  candidates[5] = colors.product(colors, colors, colors, colors)
  candidates[6] = colors.product(colors, colors, colors, colors, colors)
  candidates[7] = colors.product(colors, colors, colors, colors, colors, colors)
  patterns.sum { |pattern| solve(pattern, candidates) }
end

def solve(pattern, candidates)
  (1..7).each do |i|
    candidates[i].each do |candidate|
      return i if matches(candidate, pattern)
    end
  end
  8
end

def matches(candidate, pattern)
  candidate = (candidate * 8)[0, pattern.length]
  candidate.zip(pattern.chars).all? { |c1, c2| c1 == c2 || c2 == "?" }
end

p main

# 7954 - input-large.txt answer
