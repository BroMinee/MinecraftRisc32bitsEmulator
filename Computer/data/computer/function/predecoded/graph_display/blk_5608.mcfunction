# 2 instructions, from pc 5608 to 5612
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x21, x19, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x21 set from storage computer:alu result
# jal x0, -476
data modify storage computer:cpu pc set value 5136
return 1
