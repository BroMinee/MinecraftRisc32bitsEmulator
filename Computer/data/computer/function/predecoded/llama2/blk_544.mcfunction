# 5 instructions, from pc 544 to 560
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# lui x11, 12288
data modify storage computer:cpu x11 set value 12288
# addi x11, x11, -1124
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value -1124
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x12, x0, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x10, x2, 268
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 268
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 8540
data modify storage computer:cpu x1 set value 564
data modify storage computer:cpu pc set value 9100
return 1
