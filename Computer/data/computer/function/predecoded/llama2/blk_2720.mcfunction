# 2 instructions, from pc 2720 to 2724
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# flt.s x15, f8, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f8
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 128
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 2728
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2852
return 1
