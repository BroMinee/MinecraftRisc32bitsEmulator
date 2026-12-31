# 3 instructions, from pc 3232 to 3240
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# flw f14, 0(x14)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flt.s x13, f15, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/flt.s
data modify storage computer:cpu x13 set from storage computer:alu result
# beq x13, x0, 12
execute store result score _rs1 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 3244
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3252
return 1
