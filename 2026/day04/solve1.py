with open("input-large.txt") as f:
    patterns = f.read().splitlines()

colors = ['r', 'o', 'y', 'g', 'b', 'v']
candidates = [1] * 9
candidates[1] = [ c1 for c1 in colors ]
candidates[2] = [ c1 + c2 for c1 in candidates[1] for c2 in colors ]
candidates[3] = [ c1 + c2 for c1 in candidates[2] for c2 in colors ]
candidates[4] = [ c1 + c2 for c1 in candidates[3] for c2 in colors ]
candidates[5] = [ c1 + c2 for c1 in candidates[4] for c2 in colors ]
candidates[6] = [ c1 + c2 for c1 in candidates[5] for c2 in colors ]
candidates[7] = [ c1 + c2 for c1 in candidates[6] for c2 in colors ]

def matches(s, pattern):
    s = (s * 8)[0:len(pattern)]
    return all(c1 == c2 or c2 == '?' for c1, c2 in zip(s, pattern))

def find_match(pattern):
    for i in range(1, 8):
        for s in candidates[i]:
            if matches(s, pattern):
                return i
    return 8

sum = 0
for pattern in patterns:
    sum += find_match(pattern)

print(sum)
