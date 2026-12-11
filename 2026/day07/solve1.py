with open("input-large.txt") as f:
    lines = f.read().splitlines()
rules = {}
for line in lines:
    key, rule = line.split(" is ")
    rules[key] = rule


def add_vector(point, vector):
    x, y = point
    dx, dy = vector
    return (x + dx, y + dy)


def between(point1, point2):
    x1, y1 = point1
    x2, y2 = point2
    return ((x1 + x2) // 2, (y1 + y2) // 2)


def traverse(key):
    rule = rules[key]
    if rule.startswith("at"):
        rule = rule.removeprefix("at ")
        x, y = rule.split(",")
        return (int(x), int(y))
    elif rule.startswith("bet"):
        rule = rule.removeprefix("between ")
        key1, key2 = rule.split(" and ")
        return between(traverse(key1), traverse(key2))
    elif rule.startswith(("+", "-")):
        left, key = rule.split(" from ")
        x, y = left.split(",")
        x, y = (int(x), int(y))
        return add_vector(traverse(key), (x, y))


print(traverse("SHOVEL"))

# 10185,13797 - input-small.txt answer
# 17517,15487 - input-large.txt answer
