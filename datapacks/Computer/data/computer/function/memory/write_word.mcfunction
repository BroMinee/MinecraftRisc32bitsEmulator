# public void writeWord(int addr, int value)
# Input:  computer:cpu _mem_addr, computer:alu a (value to write)
# Output: None
# Update: RAM at _mem_addr (or screen MMIO)

scoreboard players add write stats 1

# _mem_word = value to write
data modify storage computer:cpu _mem_word set from storage computer:alu a

# A full-word write overwrites the cell, so no read and no materialization is needed.
data modify storage computer:cpu _mem_word_addr set compute default integer computer:memory/word_addr

# Store into pre-decoded code: its predecoded functions would be stale, so fall back to the slow path
execute if score predecoded alu matches 1 run function computer:memory/__internal/check_code_write

# Check MMIO ranges
execute store result score _addr alu run data get storage computer:cpu _mem_word_addr

# 7-segment display (0x0FFE0000-0x0FFE001C = 268304384-268304412)
execute if score _addr alu matches 268304384..268304412 run return run function computer:7seg/write_7seg

# Check if address is in screen MMIO range (268369920 - 268386300)
execute if score _addr alu matches 268369920..268386300 run return run function computer:screen/__internal/write_pixel with storage computer:cpu

# Write word back to RAM
function computer:memory/__internal/write_word with storage computer:cpu

# Check MMIO stdout control (0x0FFE0500 = 268305664): flush if written 1
execute if score _addr alu matches 268305664 run function computer:cycle/stdout/flush
