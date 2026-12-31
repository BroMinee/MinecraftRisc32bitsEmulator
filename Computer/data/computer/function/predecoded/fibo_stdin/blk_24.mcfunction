# 3 instructions, from pc 24 to 32
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x11, x0, 252
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 252
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x10, x2, 52
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 52
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 3100
data modify storage computer:cpu x1 set value 36
data modify storage computer:cpu pc set value 3132
return 1
