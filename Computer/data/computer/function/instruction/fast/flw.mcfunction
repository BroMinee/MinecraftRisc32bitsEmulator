# flw from pre-decoded code: reads the float cache of the RAM cell directly when _mem_addr is aligned, outside
# the MMIO area (0x0FFE0000-0x0FFFFFFF) and the cell has a float_value, otherwise falls back to instruction/flw
# Input:  computer:cpu _mem_addr
# Output: computer:alu result (float)
execute store result score _ma alu run data get storage computer:cpu _mem_addr
execute store result score _mo alu run compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"_mem_addr"},"right":4}
execute unless score _mo alu matches 0 run return run function computer:instruction/flw
execute if score _ma alu matches 268304384..268435455 run return run function computer:instruction/flw
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/flw
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
