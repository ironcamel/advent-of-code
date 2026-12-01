import math
from collections import Counter

with open("input-large.txt") as file:
    counter = Counter(map(int, file))

items = [num for num, _cnt in counter.most_common()[-3:]]
print(math.prod(items))
