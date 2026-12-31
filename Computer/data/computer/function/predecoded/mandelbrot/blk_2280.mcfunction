# 3 instructions, from pc 2280 to 2288
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x12, x20, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x20, x20, 7
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 7
function computer:instruction/addi
data modify storage computer:cpu x20 set from storage computer:alu result
# jal x0, -536
data modify storage computer:cpu pc set value 1752
return 1
