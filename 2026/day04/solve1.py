from itertools import product

with open("input-large.txt") as f:
    patterns = f.read().splitlines()

colors = ["r", "o", "y", "g", "b", "v"]
candidates = [list(product(colors, repeat=i)) for i in range(8)]


def matches(s, pattern):
    s = (s * 8)[0 : len(pattern)]
    return all(c1 == c2 or c2 == "?" for c1, c2 in zip(s, pattern))


def find_match(pattern):
    for i in range(1, 8):
        for s in candidates[i]:
            if matches(s, pattern):
                return i
    return 8


print(sum(find_match(p) for p in patterns))

# 7954 - input-large.txt answer
