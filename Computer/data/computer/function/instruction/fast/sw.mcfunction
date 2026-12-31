# sw from pre-decoded code: writes the RAM cell directly when _mem_addr is aligned, outside the MMIO area
# (0x0FFE0000-0x0FFFFFFF) and outside the pre-decoded code, or the screen pixel when it is aligned in the
# screen range, otherwise falls back to instruction/sw
# Input:  computer:cpu _mem_addr, computer:cpu rs2_val
# Output: None
# Update: RAM at _mem_addr, or the screen pixel
execute store result score _ma alu run data get storage computer:cpu _mem_addr
execute store result score _mo alu run compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"_mem_addr"},"right":4}
execute unless score _mo alu matches 0 run return run function computer:instruction/sw
execute if score _ma alu matches 268369920..268386300 run return run function computer:screen/__internal/fast_write_pixel
execute if score _ma alu matches 268304384..268435455 run return run function computer:instruction/sw
execute if score predecoded alu matches 1 if score _ma alu >= code_start alu if score _ma alu < code_end alu run return run function computer:instruction/sw
scoreboard players add write stats 1
execute if data storage computer:cpu {rs2_val: 0} run return run function computer:memory/__internal/fast_write_word_zero with storage computer:cpu
function computer:memory/__internal/fast_write_word with storage computer:cpu
