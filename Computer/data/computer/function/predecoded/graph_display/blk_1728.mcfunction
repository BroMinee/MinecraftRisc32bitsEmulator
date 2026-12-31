# 2 instructions, from pc 1728 to 1732
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# flt.s x29, f17, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f17
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/flt.s
data modify storage computer:cpu x29 set from storage computer:alu result
# beq x29, x0, 2388
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 1736
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4120
return 1
