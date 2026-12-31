# 3 instructions, from pc 0 to 8
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x15, x10, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 16
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x14, x10, 14
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 14
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# mul x13, x14, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 12
return 1
