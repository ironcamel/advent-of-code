with open("input-large.txt") as f:
    lines = f.read().splitlines()


def check(chunks, i):
    c = None
    for chunk in chunks:
        if c is None and chunk[i] != "?":
            c = chunk[i]
        if c and chunk[i] != "?" and chunk[i] != c:
            return False
    return True


def solve(text):
    for i in range(3, 2000):
        chunks = [text[j : j + i] for j in range(0, len(text), i)]
        for chunk in chunks:
            if check(chunks, 1) and check(chunks, 2) and check(chunks, 3):
                return i


text = "".join(lines)
print(solve(text))
