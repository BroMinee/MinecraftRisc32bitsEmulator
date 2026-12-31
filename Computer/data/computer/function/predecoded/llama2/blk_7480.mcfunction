# 2 instructions, from pc 7480 to 7484
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# feq.s x15, f10, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/feq.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 192
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 7488
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 7676
return 1
