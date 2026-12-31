# 2 instructions, from pc 4876 to 4880
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# or x12, x11, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/or
data modify storage computer:cpu x12 set from storage computer:alu result
# bltu x19, x12, 24
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/bltu
data modify storage computer:cpu pc set value 4884
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4904
return 1
