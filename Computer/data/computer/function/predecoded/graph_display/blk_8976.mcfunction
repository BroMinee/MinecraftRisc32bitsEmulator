# 2 instructions, from pc 8976 to 8980
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x10, x10, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x0, -804
data modify storage computer:cpu pc set value 8176
return 1
