import sys

with open("input-large.txt", "r") as f:
    line = f.read().strip()

buttons = [b.strip("[]") for b in line.split()]
numbers = set([0])


def press(button, state):
    if button == "bksp":
        if state < 10:
            new_state = 0
        else:
            new_state = int(str(state)[0:-1])
    elif button == "oct":
        new_state = int(oct(state)[2:])
        pass
    elif button.startswith("*"):
        new_state = state * int(button[1])
    elif button.startswith("/"):
        new_state = state // int(button[1])
    elif "->" in button:
        new_state = int(str(state).replace(button[0], button[3]))
    elif len(button) == 1:
        if state == 0:
            new_state = int(button)
        else:
            new_state = int(str(state) + button)
    else:
        raise ValueError(f"bad button: {button}")

    return new_state if len(str(new_state)) <= 4 else state


def search(state):
    for button in buttons:
        new_state = press(button, state)
        if new_state not in numbers:
            numbers.add(new_state)
            search(new_state)


sys.setrecursionlimit(5000)
search(0)
print(sum(numbers))

# 35332647 - input-small.txt answer
# 40365486 - input-large.txt answer
