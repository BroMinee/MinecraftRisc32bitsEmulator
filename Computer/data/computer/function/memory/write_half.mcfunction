# public void writeHalf(int addr, int value)
# Input:  computer:cpu _mem_addr, computer:alu a (value to write)
# Output: None
# Update: RAM at _mem_addr

scoreboard players add write stats 1
# Save value before compute_addr clobbers alu
data modify storage computer:cpu _mem_val set from storage computer:alu a

# Compute word-aligned address, byte offset, shift, read existing word
function computer:memory/__internal/compute_addr

# Store into pre-decoded code: its predecoded functions would be stale, so fall back to the slow path
execute if score predecoded alu matches 1 run function computer:memory/__internal/check_code_write

# SH is read-modify-write. If the cell holds only float_value (FSW), rebuild the int bits.
function computer:memory/__internal/maybe_materialize with storage computer:cpu

##!execute store result storage computer:alu result int 1 run compute-java shr_u computer:cpu _mem_word computer:cpu _mem_shift
##!data modify storage computer:alu b set value 65535
##!execute store result storage computer:cpu _mem_old int 1 run compute-java and computer:alu result computer:alu b
##!data modify storage computer:alu b set value 65535
##!execute store result storage computer:cpu _mem_new int 1 run compute-java and computer:cpu _mem_val computer:alu b
##!execute store result storage computer:alu result int 1 run compute-java sub computer:cpu _mem_new computer:cpu _mem_old
##!execute store result storage computer:alu result int 1 run compute-java shl computer:alu result computer:cpu _mem_shift
##!execute store result storage computer:cpu _mem_word int 1 run compute-java add computer:cpu _mem_word computer:alu result
##!function computer:memory/__internal/write_word with storage computer:cpu
##!return 0

execute if data storage computer:cpu {_mem_byte_off:3} run data modify storage computer:cpu _mem_word set compute default integer computer:memory/sb_top
execute if data storage computer:cpu {_mem_byte_off:2} run data modify storage computer:cpu _mem_word set compute default integer computer:memory/sh_top
execute unless data storage computer:cpu {_mem_byte_off:2} unless data storage computer:cpu {_mem_byte_off:3} run data modify storage computer:cpu _mem_word set compute default integer computer:memory/sh_low

# Write word back to RAM
function computer:memory/__internal/write_word with storage computer:cpu
