# 2 instructions, from pc 4640 to 4644
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x12, x14, 87
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 87
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# jal x0, -292
data modify storage computer:cpu pc set value 4352
return 1
