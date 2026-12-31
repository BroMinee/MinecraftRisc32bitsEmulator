# 2 instructions, from pc 4308 to 4312
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x10, x0, 9
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 9
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# bltu x10, x8, 420
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/bltu
data modify storage computer:cpu pc set value 4316
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4732
return 1
