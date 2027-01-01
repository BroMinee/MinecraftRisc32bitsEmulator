# 4 instructions, from pc 10204 to 10216
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x14, 16384
data modify storage computer:cpu x14 set value 16384
# flw f15, -780(x14)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},-780]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:-780}
data modify storage computer:alu result set value "none"
function computer:memory/__internal/fast_read_word_float with storage computer:cpu
execute if data storage computer:alu {result:"none"} run return run function computer:instruction/fast/flw_slow {pc:10208,next:10212,rd:"f15",rest:2}
scoreboard players add read stats 1
scoreboard players add flw_cache_hit stats 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flt.s x14, f10, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/flt.s
data modify storage computer:cpu x14 set from storage computer:alu result
# bne x14, x0, 196
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 10220
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 10412
return 1
