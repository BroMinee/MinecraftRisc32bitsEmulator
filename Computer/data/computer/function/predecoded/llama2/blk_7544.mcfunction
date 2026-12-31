# 6 instructions, from pc 7544 to 7564
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# flw f14, -132(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-132]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:-132}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:7548,next:7552,rd:"f14",rest:4}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f14 set from storage computer:alu result
# addi x13, x0, 0
data modify storage computer:cpu x13 set value 0
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# fle.s x14, f14, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fle.s
data modify storage computer:cpu x14 set from storage computer:alu result
# beq x14, x0, 508
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 7568
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 8072
return 1
