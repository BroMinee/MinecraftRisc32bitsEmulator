# 4 instructions, from pc 7424 to 7436
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# andi x15, x13, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 15
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x13, x0, 9
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 9
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x14, x15, 48
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 48
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# bltu x13, x15, 60
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bltu
data modify storage computer:cpu pc set value 7440
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 7496
return 1
