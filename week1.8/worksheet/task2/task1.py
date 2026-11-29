from dice import Die
from dice import D6
import matplotlib.pyplot as plt

sixSided = D6()
rolls = {}
for i in range(10):
    currentRoll = sixSided.roll()

    if currentRoll in rolls:
        rolls[currentRoll]+=1
    else:
        rolls[currentRoll] = 1

x = rolls.keys()
y= rolls.values()

plt.bar(x,y)
plt.xlabel("number")
plt.ylabel("frequency")
plt.show()


