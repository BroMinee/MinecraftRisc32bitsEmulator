# 4 instructions, from pc 616 to 628
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x11, x8, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x12, x0, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x10, x2, 124
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 124
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 8472
data modify storage computer:cpu x1 set value 632
data modify storage computer:cpu pc set value 9100
return 1
