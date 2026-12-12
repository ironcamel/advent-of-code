def main
  lines = parse_input('input-large.txt')
  width = lines.first.length
  trees = lines.flat_map.with_index do |line, i|
    line.chars.filter_map.with_index do |c, j|
      [i, j] if c == '#'
    end
  end.to_set

  trees.sum do |point|
    i1, j1 = point
    (j1 + 1...width).count do |j2|
      i2 = i1
      i3 = i1 + j2 - j1
      j3 = j1
      i4 = i3
      j4 = j2
      [[i2, j2], [i3, j3], [i4, j4]].all? { |t| trees.member?(t) }
    end
  end
end

def parse_input(path) = File.readlines(path).map(&:chomp)

p main

# 320 - input-large.txt answer
