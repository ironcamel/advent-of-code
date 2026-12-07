with open("input-large.txt") as f:
    lines = f.read().splitlines()

grid = {}
for line in lines:
    node, nodes = line.split("-")
    node = int(node)
    nodes = [int(n) for n in nodes.split(",")]
    grid[node] = grid.get(node, set())
    grid[node] |= set(nodes)
    for node2 in nodes:
        grid[node2] = grid.get(node2, set())
        grid[node2].add(node)

while len(grid) > 1:
    to_delete = [node for node in grid if len(grid[node]) <= 3]
    for node in to_delete:
        for node2 in grid[node]:
            grid[node2].remove(node)
        del grid[node]

print(list(grid)[0])

# 6 - input-small.txt answer
# 1072 - input-large.txt answer
