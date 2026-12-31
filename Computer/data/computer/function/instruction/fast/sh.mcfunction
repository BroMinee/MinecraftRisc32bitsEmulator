# sh from pre-decoded code: read-modify-write of the RAM cell, as memory/write_half, when the cell holds an
# int value and is outside the pre-decoded code, otherwise falls back to instruction/sh
# Input:  computer:cpu _mem_addr, computer:cpu rs2_val
# Output: None
# Update: RAM at _mem_addr
execute store result score _mo alu store result storage computer:cpu _mem_byte_off int 1 run compute default integer computer:memory/fast_byte_off
execute store result score _ma alu store result storage computer:cpu _mem_word_addr int 1 run compute default integer computer:memory/fast_word_addr
execute if score predecoded alu matches 1 if score _ma alu >= code_start alu if score _ma alu < code_end alu run return run function computer:instruction/sh
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_aligned with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/sh
scoreboard players add write stats 1
data modify storage computer:cpu _mem_word set from storage computer:alu result
data modify storage computer:cpu _mem_val set from storage computer:cpu rs2_val
execute if score _mo alu matches 3 run data modify storage computer:cpu _mem_word set compute default integer computer:memory/sb_top
execute if score _mo alu matches 2 run data modify storage computer:cpu _mem_word set compute default integer computer:memory/sh_top
execute if score _mo alu matches 0..1 run data modify storage computer:cpu _mem_word set compute default integer computer:memory/sh_low
execute if data storage computer:cpu {_mem_word: 0} run return run function computer:memory/__internal/fast_write_word_aligned_zero with storage computer:cpu
function computer:memory/__internal/fast_write_word_aligned with storage computer:cpu
