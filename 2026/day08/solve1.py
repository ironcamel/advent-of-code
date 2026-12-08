with open ("input-large.txt") as f:
    lines = f.read().splitlines()

_, seed = lines[0].split(": ")
_, start = lines[1].split(": ")
_, length = lines[2].split(": ")
seed = " " + seed
start = int(start)
length = int(length)
i = 0
while len(seed) < start + length + 1:
    i += 1
    seed += (seed[i:i+i])[::-1]

print(seed[start:start+length])

# dceacbed - input-small.txt answer
# dfkhtpfbdhtpvkpf - input-large.txt answer
