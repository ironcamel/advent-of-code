path = "input-large.txt"
with open(path, "r") as file:
    numbers = [*map(int, file)]

counts = {}
for n in numbers:
    if counts.get(n):
        counts[n] += 1
    else:
        counts[n] = 1

items = [(cnt, num) for num, cnt in counts.items()]
items.sort(key=lambda x: x[0], reverse=True)
items = [x[1] for x in items[0:3]]

product = 1
for n in items:
    product *= n

print(product)
