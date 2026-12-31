# 3 instructions, from pc 64 to 72
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x12, x15, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x14, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x0, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 76
return 1
