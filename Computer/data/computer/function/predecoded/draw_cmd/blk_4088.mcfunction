# 3 instructions, from pc 4088 to 4096
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# add x8, x8, x27
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/add
data modify storage computer:cpu x8 set from storage computer:alu result
# sub x18, x18, x24
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/sub
data modify storage computer:cpu x18 set from storage computer:alu result
# sub x19, x25, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/sub
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 4100
return 1
