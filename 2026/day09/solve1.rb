require 'set'

N = [-1, 0].freeze
S = [1, 0].freeze
W = [0, -1].freeze
E = [0, 1].freeze

CONN = { N => %w[F 7 |], S => %w[L J |], W => %w[F L -], E => %w[7 J -] }.freeze

SHAPES = {
  Set[N, S] => '|', Set[W, E] => '-',
  Set[N, E] => 'L', Set[N, W] => 'J',
  Set[S, E] => 'F', Set[S, W] => '7'
}.freeze

def main
  lines = File.readlines(ARGV.fetch(0, 'input-large.txt')).map(&:chomp)
  board = lines.flat_map.with_index do |line, i|
    line.chars.map.with_index do |char, j|
      [[i, j], char]
    end
  end.to_h

  loop do
    prev_cnt = board.values.count('.')
    board.each do |pos, c|
      next unless c == '.'

      handle_adjacent_wires(board, pos)
      handle_narrow_straights(board, pos)
    end
    break if board.values.count('.') == prev_cnt
  end

  score(board)
end

def score(board)
  weights = { '|' => 2, '-' => 3, 'F' => 5, '7' => 7, 'L' => 11, 'J' => 13 }
  board.sum { |(i, j), c| weights.fetch(c, 0) * (1 + i + 1000 * j) }
end

def handle_narrow_straights(board, pos)
  dirs = CONN.keys.select { |d| can_connect(board, pos, d) }.to_set
  board[pos] = SHAPES[dirs] if SHAPES.key?(dirs)
end

def can_connect(board, pos, vec)
  t = tile(board, pos, vec)
  t == '.' || CONN[vec].include?(t)
end

# Later rules override earlier ones, so the order matters.
def handle_adjacent_wires(board, pos)
  w = CONN[W].include?(tile(board, pos, W))
  e = CONN[E].include?(tile(board, pos, E))
  n = CONN[N].include?(tile(board, pos, N))
  s = CONN[S].include?(tile(board, pos, S))
  board[pos] = '-' if w && e
  board[pos] = '|' if n && s
  board[pos] = '7' if w && s
  board[pos] = 'F' if e && s
  board[pos] = 'J' if w && n
  board[pos] = 'L' if e && n
end

def tile(board, pos, vec)
  board[[pos[0] + vec[0], pos[1] + vec[1]]]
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

# 1853455 - input-small.txt answer
# 8028864417 - input-large.txt answer
