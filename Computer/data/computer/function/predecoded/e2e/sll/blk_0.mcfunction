# 6 instructions, from pc 0 to 20
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# addi x1, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x2, x0, 1094
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1094
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# sll x3, x2, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/sll
data modify storage computer:cpu x3 set from storage computer:alu result
# sll x3, x3, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x3
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/sll
data modify storage computer:cpu x3 set from storage computer:alu result
# addi x1, x0, 33
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 33
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# sll x4, x3, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x3
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/sll
data modify storage computer:cpu x4 set from storage computer:alu result
data modify storage computer:cpu pc set value 24
return 1
