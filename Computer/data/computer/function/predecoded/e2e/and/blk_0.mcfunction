# 3 instructions, from pc 0 to 8
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x1, -1352667136
data modify storage computer:cpu x1 set value -1352667136
# lui x2, 1352724480
data modify storage computer:cpu x2 set value 1352724480
# and x3, x1, x2
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/and
data modify storage computer:cpu x3 set from storage computer:alu result
data modify storage computer:cpu pc set value 12
return 1
