with open("input-large.txt") as file:
    program = list(file.read().strip())

next_color = {"r": "o", "o": "y", "y": "g", "g": "b", "b": "v", "v": "r"}
dist = 0
c = "r"
for p in program:
    c = next_color[c]
    dist += 1
    while c != p:
        c = next_color[c]
        dist += 1

print(dist)

# 3840 - input-large.txt answer
