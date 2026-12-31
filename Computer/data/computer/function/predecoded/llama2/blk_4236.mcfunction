# 4 instructions, from pc 4236 to 4248
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x13, 4096
data modify storage computer:cpu x13 set value 4096
# addi x13, x13, 192
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 192
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x12, x0, 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 8
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# jal x1, 3812
data modify storage computer:cpu x1 set value 4252
data modify storage computer:cpu pc set value 8060
return 1
