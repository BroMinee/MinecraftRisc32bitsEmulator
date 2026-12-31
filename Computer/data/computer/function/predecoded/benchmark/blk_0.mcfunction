# 4 instructions, from pc 0 to 12
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x2, 4096
data modify storage computer:cpu x2 set value 4096
# addi x2, x2, 352
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 352
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# addi x8, x0, 1000
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1000
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x5, x0, 328
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 328
function computer:instruction/addi
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 16
return 1
