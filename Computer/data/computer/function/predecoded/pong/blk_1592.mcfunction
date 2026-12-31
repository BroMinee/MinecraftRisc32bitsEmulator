# 4 instructions, from pc 1592 to 1604
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# slt x12, x12, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/slt
data modify storage computer:cpu x12 set from storage computer:alu result
# slt x13, x0, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/slt
data modify storage computer:cpu x13 set from storage computer:alu result
# and x12, x12, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/and
data modify storage computer:cpu x12 set from storage computer:alu result
# bne x12, x0, 904
execute store result score _rs1 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 1608
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2508
return 1
