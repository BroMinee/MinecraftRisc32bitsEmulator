# 4 instructions, from pc 0 to 12
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x1, -1352667136
data modify storage computer:cpu x1 set value -1352667136
# addi x1, x0, 1802
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1802
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# xori x2, x1, 1175
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 1175
function computer:instruction/xori
data modify storage computer:cpu x2 set from storage computer:alu result
# xori x3, x1, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -1
function computer:instruction/xori
data modify storage computer:cpu x3 set from storage computer:alu result
data modify storage computer:cpu pc set value 16
return 1
