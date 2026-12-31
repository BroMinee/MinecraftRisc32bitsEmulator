# 5 instructions, from pc 4428 to 4444
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# add x9, x9, x16
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/add
data modify storage computer:cpu x9 set from storage computer:alu result
# or x15, x8, x9
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/or
data modify storage computer:cpu x15 set from storage computer:alu result
# add x18, x18, x21
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/add
data modify storage computer:cpu x18 set from storage computer:alu result
# sub x20, x26, x9
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/sub
data modify storage computer:cpu x20 set from storage computer:alu result
# bltu x22, x15, -56
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bltu
data modify storage computer:cpu pc set value 4448
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4388
return 1
