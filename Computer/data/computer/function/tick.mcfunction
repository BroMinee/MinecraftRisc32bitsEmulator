function computer:cycle/input/write_keys_to_memory

# Update cursor position every tick
execute as @p at @s anchored eyes run function computer:look

# Welcome messages (see load.mcfunction)
execute as @a unless score @s computer_welcome matches 1 run function computer:welcome
