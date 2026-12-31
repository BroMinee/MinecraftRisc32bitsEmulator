# 4 instructions, from pc 1028 to 1040
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x11, x5, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x31, x7, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
# addi x29, x20, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
# addi x5, x21, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 1044
return 1
