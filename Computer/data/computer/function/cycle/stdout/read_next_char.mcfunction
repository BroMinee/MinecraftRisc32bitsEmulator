# Read one byte from RAM, convert to char, append it, loop
# Input: computer:cpu _mem_addr (current address in stdout buffer)

# Read byte at _mem_addr
function computer:memory/read_byte

# If null terminator stop (a pending newline is dropped: tellraw already ends the line)
execute if data storage computer:alu {result: 0} run return 0

# Newline: shown only when another character follows it
execute if score _stdout_nl alu matches 1 run data modify storage computer:memory stdout_parts append from storage computer:ascii_10 value
scoreboard players set _stdout_nl alu 0
execute if data storage computer:alu {result: 10} run scoreboard players set _stdout_nl alu 1
execute unless data storage computer:alu {result: 10} run function computer:cycle/stdout/byte_to_char with storage computer:alu

# _mem_addr += 1
data modify storage computer:alu a set from storage computer:cpu _mem_addr
data modify storage computer:alu b set value 1
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result

# Stop if we reached end of buffer (0x0FFE_0600 = 268305920)
execute if data storage computer:cpu {_mem_addr: 268305920} run return 0

# else cycle
function computer:cycle/stdout/read_next_char
