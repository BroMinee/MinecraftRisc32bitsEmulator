# 5 instructions, from pc 8420 to 8436
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x12, x2, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# lui x8, -858992640
data modify storage computer:cpu x8 set value -858992640
# addi x13, x12, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x8, x8, -819
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value -819
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x9, x0, 9
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 9
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 8440
return 1
