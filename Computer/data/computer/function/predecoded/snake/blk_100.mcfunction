# 3 instructions, from pc 100 to 108
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x11, x0, 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 8
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x10, x2, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 16
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 4720
data modify storage computer:cpu x1 set value 112
data modify storage computer:cpu pc set value 4828
return 1
