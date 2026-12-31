# 3 instructions, from pc 124 to 132
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x15, x0, 100
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 100
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x22, x10, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
# bltu x15, x10, 1824
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/bltu
data modify storage computer:cpu pc set value 136
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 1956
return 1
