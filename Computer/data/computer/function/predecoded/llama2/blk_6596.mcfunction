# 3 instructions, from pc 6596 to 6604
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lui x5, 268304384
data modify storage computer:cpu x5 set value 268304384
# addi x14, x12, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x5, x5, 1284
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value 1284
function computer:instruction/addi
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 6608
return 1
