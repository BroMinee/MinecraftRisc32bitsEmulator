# 3 instructions, from pc 460 to 468
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x6, x31, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x31, x31, 7
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu imm set value 7
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
# jal x0, -356
data modify storage computer:cpu pc set value 112
return 1
