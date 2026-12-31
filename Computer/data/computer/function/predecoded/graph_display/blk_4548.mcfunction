# 5 instructions, from pc 4548 to 4564
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x14, x5, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x10, x31, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x17, x0, 40
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 40
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
# addi x31, x0, 115
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 115
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
# addi x5, x0, 9
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 9
function computer:instruction/addi
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 4568
return 1
