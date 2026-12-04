with open("input-large.txt") as f:
    text = f.read()

len_i = len(text.splitlines())
len_j = len(text.splitlines()[0])
m = {}
points = []
for i, line in enumerate(text.splitlines()):
    m[i] = {}
    for j, c in enumerate(line):
        if c == "#":
            m[i][j] = c
            points.append((i, j))

num_squares = 0
for point in points:
    i1, j1 = point
    for j2 in range(j1 + 1, len_j):
        if m.get(i1, {}).get(j2):
            i3 = j2 - j1 + i1
            j3 = j1
            i4 = i3
            j4 = j2
            if m.get(i3, {}).get(j3) and m.get(i4, {}).get(j4):
                num_squares += 1

print(num_squares)

# 320 - input-large.txt answer
