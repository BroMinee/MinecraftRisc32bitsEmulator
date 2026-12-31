# 2 instructions, from pc 8 to 12
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x1, x1, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# jal x4, 12
data modify storage computer:cpu x4 set value 16
data modify storage computer:cpu pc set value 24
return 1
