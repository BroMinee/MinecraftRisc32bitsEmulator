# 4 instructions, from pc 1076 to 1088
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x12, x12, -32
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value -32
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# andi x12, x12, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x16, x0, 94
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 94
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
# bltu x16, x12, 508
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/bltu
data modify storage computer:cpu pc set value 1092
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 1596
return 1
