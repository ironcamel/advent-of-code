@vec_n = [-1, 0]
@vec_s = [1, 0]
@vec_w = [0, -1]
@vec_e = [0, 1]
@conn_n = %w[F 7 |]
@conn_s = %w[L J |]
@conn_w = %w[F L -]
@conn_e = %w[7 J -]

def main
  lines = File.readlines('input-large.txt').map(&:chomp)
  board = lines.flat_map.with_index do |line, i|
    line.chars.map.with_index do |char, j|
      [[i, j], char]
    end
  end.to_h

  prev_cnt = 0
  curr_cnt = board.values.count { |v| v == '.' }
  while prev_cnt != curr_cnt
    prev_cnt = curr_cnt
    board.each do |point, c|
      next unless c == '.'

      handle_adjacent_wires(board, point)
      handle_narrow_straights(board, point)
    end
    curr_cnt = board.values.count { |v| v == '.' }
  end

  score(board)
end

def score(board)
  board.map do |point, c|
    i, j = point
    factor = 1 + i + 1000 * j
    case c
    when '|'
      2 * factor
    when '-'
      3 * factor
    when 'F'
      5 * factor
    when '7'
      7 * factor
    when 'L'
      11 * factor
    when 'J'
      13 * factor
    else
      0
    end
  end.sum
end

def handle_narrow_straights(board, p)
  dirs = [@vec_n, @vec_s, @vec_w, @vec_e].filter { |d| can_connect(board, p, d) }.to_set

  if dirs == Set[@vec_n, @vec_s]
    board[p] = '|'
  elsif dirs == Set[@vec_w, @vec_e]
    board[p] = '-'
  elsif dirs == Set[@vec_n, @vec_e]
    board[p] = 'L'
  elsif dirs == Set[@vec_n, @vec_w]
    board[p] = 'J'
  elsif dirs == Set[@vec_s, @vec_e]
    board[p] = 'F'
  elsif dirs == Set[@vec_s, @vec_w]
    board[p] = '7'
  end
end

def can_connect(board, p, vec)
  tile = board.fetch(add_vector(p, vec), '#')
  return false if tile == '#'

  case vec
  when @vec_n
    (@conn_n + ['.']).include?(tile)
  when @vec_s
    (@conn_s + ['.']).include?(tile)
  when @vec_w
    (@conn_w + ['.']).include?(tile)
  when @vec_e
    (@conn_e + ['.']).include?(tile)
  else
    raise ArgumentError, "Bad vector #{vec}"
  end
end

def handle_adjacent_wires(board, p)
  board[p] = '-' if @conn_w.include?(tile_w(board, p)) && @conn_e.include?(tile_e(board, p))
  board[p] = '|' if @conn_n.include?(tile_n(board, p)) && @conn_s.include?(tile_s(board, p))
  board[p] = '7' if @conn_w.include?(tile_w(board, p)) && @conn_s.include?(tile_s(board, p))
  board[p] = 'F' if @conn_e.include?(tile_e(board, p)) && @conn_s.include?(tile_s(board, p))
  board[p] = 'J' if @conn_w.include?(tile_w(board, p)) && @conn_n.include?(tile_n(board, p))
  board[p] = 'L' if @conn_e.include?(tile_e(board, p)) && @conn_n.include?(tile_n(board, p))
end

def add_vector(p, v)
  [p[0] + v[0], p[1] + v[1]]
end

def get_tile(board, p, vec)
  board.fetch(add_vector(p, vec), '#')
end

def tile_n(board, p)
  get_tile(board, p, @vec_n)
end

def tile_s(board, p)
  get_tile(board, p, @vec_s)
end

def tile_w(board, p)
  get_tile(board, p, @vec_w)
end

def tile_e(board, p)
  get_tile(board, p, @vec_e)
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
