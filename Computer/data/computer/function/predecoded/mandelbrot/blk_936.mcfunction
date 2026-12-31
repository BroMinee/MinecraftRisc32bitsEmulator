# 4 instructions, from pc 936 to 948
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x23, x0, 160
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 160
function computer:instruction/addi
data modify storage computer:cpu x23 set from storage computer:alu result
# addi x27, x0, 80
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 80
function computer:instruction/addi
data modify storage computer:cpu x27 set from storage computer:alu result
# addi x26, x0, 40
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 40
function computer:instruction/addi
data modify storage computer:cpu x26 set from storage computer:alu result
# jal x0, -272
data modify storage computer:cpu pc set value 676
return 1
