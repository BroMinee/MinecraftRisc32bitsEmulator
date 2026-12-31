# 4 instructions, from pc 984 to 996
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x23, x0, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 255
function computer:instruction/addi
data modify storage computer:cpu x23 set from storage computer:alu result
# addi x27, x0, 128
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 128
function computer:instruction/addi
data modify storage computer:cpu x27 set from storage computer:alu result
# addi x26, x0, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 64
function computer:instruction/addi
data modify storage computer:cpu x26 set from storage computer:alu result
# jal x0, -320
data modify storage computer:cpu pc set value 676
return 1
