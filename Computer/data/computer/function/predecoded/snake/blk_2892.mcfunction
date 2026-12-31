# 2 instructions, from pc 2892 to 2896
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# or x27, x15, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/or
data modify storage computer:cpu x27 set from storage computer:alu result
# bltu x21, x27, 24
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/bltu
data modify storage computer:cpu pc set value 2900
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 2920
return 1
