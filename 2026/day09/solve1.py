vec_n = (-1, 0)
vec_s = (1, 0)
vec_w = (0, -1)
vec_e = (0, 1)
conn_n = "F7|"
conn_s = "LJ|"
conn_w = "FL-"
conn_e = "7J-"


def main(text):
    lines = text.strip().splitlines()
    board = {}
    for i, line in enumerate(lines):
        for j, c in enumerate(line):
            board[(i, j)] = c

    prev_len = 0
    curr_len = len([c for c in board.values() if c != "."])
    while prev_len != curr_len:
        prev_len = curr_len
        for point, c in board.items():
            if c != ".":
                continue
            handle_adjacent_wires(board, point)
            handle_narrow_straights(board, point)
        curr_len = len([c for c in board.values() if c != "."])

    print(score(board))


def handle_adjacent_wires(board, p):
    if tile_w(board, p) in conn_w and tile_e(board, p) in conn_e:
        board[p] = "-"
    if tile_n(board, p) in conn_n and tile_s(board, p) in conn_s:
        board[p] = "|"
    if tile_w(board, p) in conn_w and tile_s(board, p) in conn_s:
        board[p] = "7"
    if tile_e(board, p) in conn_e and tile_s(board, p) in conn_s:
        board[p] = "F"
    if tile_w(board, p) in conn_w and tile_n(board, p) in conn_n:
        board[p] = "J"
    if tile_e(board, p) in conn_e and tile_n(board, p) in conn_n:
        board[p] = "L"


def handle_narrow_straights(board, p):
    dirs = {d for d in [vec_n, vec_s, vec_w, vec_e] if can_connect(board, p, d)}
    if dirs == {vec_n, vec_s}:
        board[p] = "|"
    elif dirs == {vec_w, vec_e}:
        board[p] = "-"
    elif dirs == {vec_n, vec_e}:
        board[p] = "L"
    elif dirs == {vec_n, vec_w}:
        board[p] = "J"
    elif dirs == {vec_s, vec_e}:
        board[p] = "F"
    elif dirs == {vec_s, vec_w}:
        board[p] = "7"


def score(board):
    sum = 0
    for (i, j), c in board.items():
        factor = 1 + i + 1000 * j
        match c:
            case "|":
                sum += 2 * factor
            case "-":
                sum += 3 * factor
            case "F":
                sum += 5 * factor
            case "7":
                sum += 7 * factor
            case "L":
                sum += 11 * factor
            case "J":
                sum += 13 * factor
    return sum


def print_board(board):
    max_i = max(i for (i, j) in board.keys())
    max_j = max(j for (i, j) in board.keys())
    for i in range(max_i + 1):
        line = ""
        for j in range(max_j + 1):
            line += board.get((i, j), " ")
        print(line)


def add_vector(p, v):
    return (p[0] + v[0], p[1] + v[1])


def get_tile(board, p, vec):
    return board.get(add_vector(p, vec), "#")


def tile_n(board, p):
    return get_tile(board, p, vec_n)


def tile_s(board, p):
    return get_tile(board, p, vec_s)


def tile_w(board, p):
    return get_tile(board, p, vec_w)


def tile_e(board, p):
    return get_tile(board, p, vec_e)


def can_connect(board, p, vec):
    tile = board.get(add_vector(p, vec))
    if not tile or tile == "#":
        return False
    if vec == vec_n:
        return tile in conn_n + "."
    elif vec == vec_s:
        return tile in conn_s + "."
    elif vec == vec_w:
        return tile in conn_w + "."
    elif vec == vec_e:
        return tile in conn_e + "."
    raise ValueError(f"Bad vector {vec}")


text = open("input-large.txt").read()
main(text)

# 1853455 - input-small.txt answer
# 8028864417 - input-large.txt answer
