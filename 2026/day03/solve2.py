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

for tree1 in trees:
    trees_to_the_bottom_right = [
        tree for tree in trees if tree[0] > tree1[0] and tree[1] > tree1[1]
    ]
    for tree2 in trees_to_the_bottom_right:
        i1, j1 = tree1
        i2, j2 = tree2
        i3 = i1 + (j2 - j1)
        j3 = j1 - (i2 - i1)
        i4 = i3 + (i2 - i1)
        j4 = j1 + (j2 - j1) - (j1 - j3)
        if (i3, j3) in trees and (i4, j4) in trees:
            num_squares += 1

print(num_squares)

# 1263 - input-large.txt answer
