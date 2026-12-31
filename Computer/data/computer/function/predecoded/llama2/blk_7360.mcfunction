# 4 instructions, from pc 7360 to 7372
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x14, 12288
data modify storage computer:cpu x14 set value 12288
# flw f15, 228(x14)
data modify storage computer:cpu pc set value 7364
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},228]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:228}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flt.s x14, f15, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/flt.s
data modify storage computer:cpu x14 set from storage computer:alu result
# beq x14, x0, 216
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 7376
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 7588
return 1
