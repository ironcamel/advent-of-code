DIRS = [[-1, 0], [1, 0], [0, -1], [0, 1]].freeze

def main
  regions = File.read(ARGV[0] || 'input-large.txt').split("\n\n")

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
  robots.sum { |robot| bfs(region, robot) }
end

# returns the number of steps to the nearest 'S'
def bfs(board, start)
  dist = { start => 0 }
  queue = [start]

  until queue.empty?
    point = queue.shift
    return dist[point] if board[point] == 'S'

    DIRS.each do |dir|
      neighbor = add_vector(point, dir)
      next unless ['.', 'S'].include?(board[neighbor])
      next if dist.key?(neighbor)

      dist[neighbor] = dist[point] + 1
      queue.push(neighbor)
    end
  end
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
