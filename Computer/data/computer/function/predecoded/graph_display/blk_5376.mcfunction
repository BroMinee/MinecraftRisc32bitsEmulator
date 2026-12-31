# 3 instructions, from pc 5376 to 5384
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# add x14, x12, x31
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/add
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x0, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 15
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# jal x0, -4556
data modify storage computer:cpu pc set value 828
return 1
