#!jvmtimer profile start computer
scoreboard objectives add Time dummy

# load runs before the player joins when the world is opened: tellraw @a here reaches nobody.
# Reset the welcome flag, tick.mcfunction shows the messages to each player once they are online.
scoreboard objectives add computer_welcome dummy
scoreboard players reset * computer_welcome
