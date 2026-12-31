# 7 instructions, from pc 0 to 24
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# addi x1, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x1, x1, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x1, x1, -2
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -2
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x1, x1, -3
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -3
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x1, x1, -4
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -4
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x1, x1, -5
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -5
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x1, x1, 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 32
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
data modify storage computer:cpu pc set value 28
return 1
