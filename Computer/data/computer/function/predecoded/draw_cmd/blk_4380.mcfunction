# 2 instructions, from pc 4380 to 4384
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# or x15, x8, x9
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/or
data modify storage computer:cpu x15 set from storage computer:alu result
# bgeu x22, x15, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 4388
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4448
return 1
