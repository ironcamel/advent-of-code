with open("input-large.txt", "r") as f:
    line = f.read().strip()

buttons = [b.strip("[]") for b in line.split()]


def press(button, state):
    if button == "bksp":
        if state < 10:
            state = 0
        else:
            state = int(str(state)[0:-1])
    elif button == "oct":
        state = int(oct(state)[2:])
        pass
    elif button.startswith("*"):
        state = state * int(button[1])
    elif button.startswith("/"):
        state = state // int(button[1])
        pass
    elif "->" in button:
        state = int(str(state).replace(button[0], button[3]))
    elif len(button) == 1:
        if state == 0:
            state = int(button)
        else:
            state = int(str(state) + button)
    else:
        raise ValueError(f"bad button: {button}")
    return state


buttons1 = [[b] for b in buttons]
buttons2 = [b1 + [b] for b1 in buttons1 for b in buttons]
buttons3 = [b2 + [b] for b2 in buttons2 for b in buttons]

numbers = set()
for button_presses in buttons1 + buttons2 + buttons3:
    state = 0
    for button in button_presses:
        state = press(button, state)
        numbers.add(state)

print(sum(numbers))

# 4268 - input-small.txt answer
# 27045 - input-large.txt answer
