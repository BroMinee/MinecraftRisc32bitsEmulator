# 2 instructions, from pc 3260 to 3264
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# fsgnj.s f15, f14, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fsgnj.s
data modify storage computer:cpu f15 set from storage computer:alu result
# addi x9, x15, 0
data modify storage computer:cpu x9 set from storage computer:cpu x15
data modify storage computer:cpu pc set value 3268
return 1
