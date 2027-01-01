# 3 instructions, from pc 11376 to 11384
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# flw f14, -880(x11)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},-880]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x11",imm:-880}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:11376,next:11380,rd:"f14",rest:2}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flt.s x15, f15, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x15, x0, -492
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 11388
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10892
return 1
