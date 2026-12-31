# 7 instructions, from pc 1560 to 1584
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# addi x15, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x14, x0, 220
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 220
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x0, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 255
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x12, x0, 86
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 86
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x11, x0, 33
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 33
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x10, x0, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 15
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 468
data modify storage computer:cpu x1 set value 1588
data modify storage computer:cpu pc set value 2052
return 1
