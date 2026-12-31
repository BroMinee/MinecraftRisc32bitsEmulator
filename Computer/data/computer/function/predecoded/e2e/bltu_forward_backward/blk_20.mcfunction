# 2 instructions, from pc 20 to 24
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x2, x2, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# bltu x2, x1, -4
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/bltu
data modify storage computer:cpu pc set value 28
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 20
return 1
