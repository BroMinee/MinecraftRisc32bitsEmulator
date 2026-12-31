# 2 instructions, from pc 4120 to 4124
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# flt.s x29, f15, f28
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f28
function computer:instruction/flt.s
data modify storage computer:cpu x29 set from storage computer:alu result
# beq x29, x0, -2364
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 4128
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1760
return 1
