# 3 instructions, from pc 3384 to 3392
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# flw f14, 0(x8)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x8
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flt.s x14, f15, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/flt.s
data modify storage computer:cpu x14 set from storage computer:alu result
# beq x14, x0, 12
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 3396
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3404
return 1
