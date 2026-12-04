with open("input-large.txt") as f:
    lines = f.read().splitlines()

width = len(lines[0])
trees = {(i, j) for i, line in enumerate(lines) for j, c in enumerate(line) if c == "#"}
num_squares = 0
for i1, j1 in trees:
    for j2 in range(j1 + 1, width):
        i2 = i1 + j2 - j1
        if (i1, j2) in trees and (i2, j1) in trees and (i2, j2) in trees:
            num_squares += 1

print(num_squares)

# 320 - input-large.txt answer
