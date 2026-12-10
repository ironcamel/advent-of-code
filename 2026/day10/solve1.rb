@vec_n = [-1, 0]
@vec_s = [1, 0]
@vec_w = [0, -1]
@vec_e = [0, 1]
@all_dirs = [@vec_n, @vec_s, @vec_w, @vec_e]

def main
  regions = File.read('input-large.txt').split("\n\n")

  regions = regions.map do |region|
    region.split("\n").flat_map.with_index do |line, i|
      line.chars.map.with_index do |char, j|
        [[i, j], char]
      end
    end.to_h
  end

  regions.map { |region| solve_region(region) }.reduce(:*)
end

def solve_region(region)
  robots = region.select { |_, v| v == '@' }.keys
  robots.map { |robot| search(region, robot).length - 1 }.sum
end

def search(board, point, visited = Set.new, path = [])
  return if visited.include?(point)

  visited.add(point)
  path << point
  return path if board[point] == 'S'

  neighbors = @all_dirs.map { |dir| add_vector(point, dir) }
                       .filter { |p| ['.', 'S'].include?(board[p]) }
                       .filter { |p| !visited.include?(p) }

  return nil if neighbors.empty?

  neighbors.map { |point| search(board, point, visited, path.clone) }
           .filter { |path| path }
           .min_by(&:length)
end

def add_vector(p, v)
  [p[0] + v[0], p[1] + v[1]]
end

def print_board(board)
  max_i = board.keys.map(&:first).max
  max_j = board.keys.map(&:last).max
  (0..max_i).each do |i|
    (0..max_j).each do |j|
      print board[[i, j]] || ' '
    end
    puts
  end
end

puts main

# 48384 - input-small.txt answer
# 37021630464 - input-large.txt answer
