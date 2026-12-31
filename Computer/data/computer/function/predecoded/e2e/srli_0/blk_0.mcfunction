# 2 instructions, from pc 0 to 4
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x2, x0, 1094
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1094
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# srli x3, x2, 0
data modify storage computer:cpu x3 set from storage computer:cpu x2
data modify storage computer:cpu pc set value 8
return 1
