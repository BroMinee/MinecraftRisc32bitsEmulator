# 3 instructions, from pc 5228 to 5236
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x6, x0, 9
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 9
function computer:instruction/addi
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x12, x14, 48
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 48
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# bltu x6, x14, 332
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
data modify storage computer:cpu pc set value 5240
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5568
return 1
